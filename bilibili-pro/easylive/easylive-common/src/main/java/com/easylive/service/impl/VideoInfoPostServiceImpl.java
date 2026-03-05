package com.easylive.service.impl;

import com.easylive.component.EsSearchComponent;
import com.easylive.component.RedisComponent;
import com.easylive.entity.config.AppConfig;
import com.easylive.entity.constants.Constants;
import com.easylive.entity.dto.SysSettingDto;
import com.easylive.entity.dto.UploadingFileDto;
import com.easylive.entity.enums.*;
import com.easylive.entity.po.VideoInfo;
import com.easylive.entity.po.VideoInfoFile;
import com.easylive.entity.po.VideoInfoFilePost;
import com.easylive.entity.po.VideoInfoPost;
import com.easylive.entity.query.SimplePage;
import com.easylive.entity.query.VideoInfoFilePostQuery;
import com.easylive.entity.query.VideoInfoFileQuery;
import com.easylive.entity.query.VideoInfoPostQuery;
import com.easylive.entity.vo.PaginationResultVO;
import com.easylive.exception.BusinessException;
import com.easylive.mappers.*;
import com.easylive.service.VideoInfoPostService;
import com.easylive.utils.CopyTools;
import com.easylive.utils.FFmpegUtils;
import com.easylive.utils.StringTools;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.io.FileUtils;
import org.apache.commons.lang3.ArrayUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.io.File;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;


/**
 * 视频信息 业务接口实现
 */
@Service("videoInfoPostService")
@Slf4j
public class VideoInfoPostServiceImpl implements VideoInfoPostService {

    @Resource
    private VideoInfoPostMapper<VideoInfoPost, VideoInfoPostQuery> videoInfoPostMapper;
    @Resource
    private VideoInfoFilePostMapper videoInfoFilePostMapper;
    @Resource
    private UserInfoMapper userInfoMapper;
    @Resource
    private VideoInfoMapper videoInfoMapper;
    @Resource
    private VideoInfoFileMapper videoInfoFileMapper;
    @Resource
    private RedisComponent redisComponent;

    @Resource
    private AppConfig appConfig;

    @Resource
    private FFmpegUtils fFmpegUtils;

    @Resource
    private EsSearchComponent esSearchComponent;

    /**
     * 根据条件查询列表
     */
    @Override
    public List<VideoInfoPost> findListByParam(VideoInfoPostQuery param) {
        return this.videoInfoPostMapper.selectList(param);
    }

    /**
     * 根据条件查询列表
     */
    @Override
    public Integer findCountByParam(VideoInfoPostQuery param) {
        return this.videoInfoPostMapper.selectCount(param);
    }

    /**
     * 分页查询方法
     */
    @Override
    public PaginationResultVO<VideoInfoPost> findListByPage(VideoInfoPostQuery param) {
        int count = this.findCountByParam(param);
        int pageSize = param.getPageSize() == null ? PageSize.SIZE15.getSize() : param.getPageSize();

        SimplePage page = new SimplePage(param.getPageNo(), count, pageSize);
        param.setSimplePage(page);
        List<VideoInfoPost> list = this.findListByParam(param);
        PaginationResultVO<VideoInfoPost> result = new PaginationResultVO(count, page.getPageSize(), page.getPageNo(), page.getPageTotal(), list);
        return result;
    }

    /**
     * 新增
     */
    @Override
    public Integer add(VideoInfoPost bean) {
        return this.videoInfoPostMapper.insert(bean);
    }

    /**
     * 批量新增
     */
    @Override
    public Integer addBatch(List<VideoInfoPost> listBean) {
        if (listBean == null || listBean.isEmpty()) {
            return 0;
        }
        return this.videoInfoPostMapper.insertBatch(listBean);
    }

    /**
     * 批量新增或者修改
     */
    @Override
    public Integer addOrUpdateBatch(List<VideoInfoPost> listBean) {
        if (listBean == null || listBean.isEmpty()) {
            return 0;
        }
        return this.videoInfoPostMapper.insertOrUpdateBatch(listBean);
    }

    /**
     * 多条件更新
     */
    @Override
    public Integer updateByParam(VideoInfoPost bean, VideoInfoPostQuery param) {
        StringTools.checkParam(param);
        return this.videoInfoPostMapper.updateByParam(bean, param);
    }

    /**
     * 多条件删除
     */
    @Override
    public Integer deleteByParam(VideoInfoPostQuery param) {
        StringTools.checkParam(param);
        return this.videoInfoPostMapper.deleteByParam(param);
    }

    /**
     * 根据VideoId获取对象
     */
    @Override
    public VideoInfoPost getVideoInfoPostByVideoId(String videoId) {
        return this.videoInfoPostMapper.selectByVideoId(videoId);
    }

    /**
     * 根据VideoId修改
     */
    @Override
    public Integer updateVideoInfoPostByVideoId(VideoInfoPost bean, String videoId) {
        return this.videoInfoPostMapper.updateByVideoId(bean, videoId);
    }

    /**
     * 根据VideoId删除
     */
    @Override
    public Integer deleteVideoInfoPostByVideoId(String videoId) {
        return this.videoInfoPostMapper.deleteByVideoId(videoId);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void saveVideoInfo(VideoInfoPost videoInfoPost, List<VideoInfoFilePost> uploadFileList) {
        //检查上传的视频分P数是否超过系统设置的最大限制
        if (uploadFileList == null) {
            uploadFileList = new ArrayList<>();
        }
        if (uploadFileList.size() > redisComponent.getSysSettingDto().getVideoCount()) {
            throw new BusinessException(ResponseCodeEnum.CODE_600);
        }

        /**
         * 1. 查询数据库中是否存在该videoId对应的记录
         * 2. 不存在则抛出异常
         * 3. 检查视频状态是否为"审核中"或"待审核"，是则不允许修改
         */
        if (!StringTools.isEmpty(videoInfoPost.getVideoId())) {
            VideoInfoPost videoInfoPostDb = videoInfoPostMapper.selectByVideoId(videoInfoPost.getVideoId());
            if (videoInfoPostDb == null) {
                throw new BusinessException(ResponseCodeEnum.CODE_600);
            }
            if (ArrayUtils.contains(new Integer[]{VideoStatusEnum.STATUS0.getStatus(), VideoStatusEnum.STATUS2.getStatus()}, videoInfoPostDb.getStatus())) {
                throw new BusinessException(ResponseCodeEnum.CODE_600);
            }
        }

        Date curDate = new Date();
        String videoId = videoInfoPost.getVideoId();
        List<VideoInfoFilePost> deleteFileList = new ArrayList<>(); //待删除的文件列表
        List<VideoInfoFilePost> addFileList = uploadFileList; //待添加的文件列表（初始化为全部上传文件）
        if (StringTools.isEmpty(videoId)) {
            //新增
            videoId = StringTools.getRandomString(Constants.LENGTH_10);
            videoInfoPost.setVideoId(videoId);
            videoInfoPost.setStatus(VideoStatusEnum.STATUS0.getStatus());
            videoInfoPost.setCreateTime(curDate);
            videoInfoPost.setLastUpdateTime(curDate);
            videoInfoPostMapper.insert(videoInfoPost);
        } else {
            //修改
            // 查询数据库中的文件列表
            VideoInfoFilePostQuery fileQuery = new VideoInfoFilePostQuery();
            fileQuery.setVideoId(videoId);
            fileQuery.setUserId(videoInfoPost.getUserId());
            List<VideoInfoFilePost> dbInfoFileList = videoInfoFilePostMapper.selectList(fileQuery);
            Map<String, VideoInfoFilePost> uploadFileMap = uploadFileList.stream()
                    .collect(Collectors.toMap(item -> item.getUploadId(), Function.identity(), (key1, key2) -> key2));

            Boolean uploadFileName = false;
            // 比较数据库文件和上传文件
            for (VideoInfoFilePost fileInfo : dbInfoFileList) {
                VideoInfoFilePost updateFile = uploadFileMap.get(fileInfo.getUploadId());
                if (updateFile == null) {
                    deleteFileList.add(fileInfo);
                } else if (!updateFile.getFileName().equals(fileInfo.getFileName())) {
                    uploadFileName = true;
                }
            }
            // 筛选新增文件
            addFileList = dbInfoFileList.stream()
                    .filter(item -> item.getFileId() == null)
                    .collect(Collectors.toList());

            // 更新视频信息
            videoInfoPost.setLastUpdateTime(curDate);
            Boolean changeVideoInfo = changeVideoInfo(videoInfoPost);

            // 设置视频状态
            if (!addFileList.isEmpty()) {
                videoInfoPost.setStatus(VideoStatusEnum.STATUS0.getStatus());
            } else if (changeVideoInfo || uploadFileName) {
                videoInfoPost.setStatus(VideoStatusEnum.STATUS2.getStatus());
            }
            videoInfoPostMapper.updateByVideoId(videoInfoPost, videoInfoPost.getVideoId());
        }

        //处理待删除文件（异步删除）
        if (!deleteFileList.isEmpty()) {
            List<String> delFileList = deleteFileList.stream().map(item -> item.getFileId()).collect(Collectors.toList());
            videoInfoFilePostMapper.deleteBatchFileId(delFileList, videoInfoPost.getUserId());
            List<String> delFilePathList = deleteFileList.stream().map(item -> item.getFilePath()).collect(Collectors.toList());
            redisComponent.addFile2DelQueue(videoId, delFilePathList);
        }

        //处理文件索引和新增文件
        /**
         * 1. 为每个文件设置索引（排序）
         * 2. 设置视频ID和用户ID
         * 3. 对新文件（fileId为null）：
         *    ◦ 生成随机fileId
         *    ◦ 设置更新类型为"更新"
         *    ◦ 设置传输结果为"待传输"
         * 4. 批量插入或更新文件记录
         */
        if (!uploadFileList.isEmpty()) {
            Integer index = 1;
            for (VideoInfoFilePost videoInfoFile : uploadFileList) {
                videoInfoFile.setFileIndex(index++);
                videoInfoFile.setVideoId(videoId);
                videoInfoFile.setUserId(videoInfoPost.getUserId());
                if (videoInfoFile.getFileId() == null) {
                    videoInfoFile.setFileId(StringTools.getRandomString(Constants.LENGTH_20));
                    videoInfoFile.setUploadType(VideoFileUpdateTypeEnum.UPDATE.getStatus());
                    videoInfoFile.setTransferResult(VideoFileTransferResultEnum.TRANSFER.getStatus());
                }
            }
            videoInfoFilePostMapper.insertOrUpdateBatch(uploadFileList);
        }
        //将新增文件加入传输队列（可能是转码、转存等异步处理）
        if (addFileList != null && !addFileList.isEmpty()) {
            for (VideoInfoFilePost videoInfoFile : addFileList) {
                videoInfoFile.setVideoId(videoId);
                videoInfoFile.setUserId(videoInfoPost.getUserId());
            }
            redisComponent.addFile2TransferQueue(addFileList);
        }
    }

    /**
     * 功能：处理视频文件转码和转移流程，包括：
     *
     * 从临时目录转移视频到正式目录
     * 合并视频分片（如果有）
     * 获取视频元信息（时长等）
     * 更新数据库状态
     * 处理转码失败情况
     * 检查并更新视频整体状态
     * @param videoInfoFile
     */
    @Override
    public void transferVideoFile(VideoInfoFilePost videoInfoFile) {
        VideoInfoFilePost updateFilePost = new VideoInfoFilePost();
        try {
            // 从Redis获取上传文件信息
            UploadingFileDto fileDto = redisComponent.getUploadVideoFile(videoInfoFile.getUserId(), videoInfoFile.getUploadId());

            // 设置临时文件路径
            String tempFilePath = appConfig.getProjectFolder() + Constants.FILE_FOLDER + Constants.FILE_FOLDER_TEMP + fileDto.getFilePath();
            File tempFile = new File(tempFilePath);

            // 设置目标文件路径
            String targetFilePath = appConfig.getProjectFolder() + Constants.FILE_FOLDER + Constants.FILE_VIDEO + fileDto.getFilePath();
            File targetFile = new File(targetFilePath);
            if (!targetFile.exists()) {
                targetFile.mkdirs();
            }
            FileUtils.copyDirectory(tempFile, targetFile);

            //删除临时文件
            FileUtils.forceDelete(tempFile);

            // 从Redis删除文件信息
            redisComponent.delVideoFileInfo(videoInfoFile.getUserId(), videoInfoFile.getUploadId());

            //合并文件
            String completeVideo = targetFilePath + Constants.TEMP_VIDEO_NAME;
            this.union(targetFilePath, completeVideo, true);

            //获取播放时长
            Integer duration = fFmpegUtils.getVideoInfoDuration(completeVideo);
            updateFilePost.setDuration(duration);
            updateFilePost.setFileSize(new File(completeVideo).length());
            updateFilePost.setFilePath(Constants.FILE_VIDEO + fileDto.getFilePath());
            updateFilePost.setTransferResult(VideoFileTransferResultEnum.SUCCESS.getStatus());
            //将视频转换为TS格式（用于HLS流媒体）
            converVideo2Ts(completeVideo);
        } catch (Exception e) {
            log.error("文件转码 失败", e);
            updateFilePost.setTransferResult(VideoFileTransferResultEnum.FAIL.getStatus());
        } finally {
            // 更新文件状态
            videoInfoFilePostMapper.updateByUploadIdAndUserId(updateFilePost, videoInfoFile.getUploadId(), videoInfoFile.getUserId());

            // 检查是否有转码失败的视频文件
            VideoInfoFilePostQuery filePostQuery = new VideoInfoFilePostQuery();
            filePostQuery.setVideoId(videoInfoFile.getVideoId());
            filePostQuery.setTransferResult(VideoFileTransferResultEnum.FAIL.getStatus());
            Integer failCount = videoInfoFilePostMapper.selectCount(filePostQuery);

            // 如果有失败的，设置视频状态为STATUS1（可能是"转码失败"状态）
            if (failCount > 0) {
                Integer duration = videoInfoFilePostMapper.sumDuration(videoInfoFile.getVideoId());
                VideoInfoPost videoInfo = new VideoInfoPost();
                videoInfo.setDuration(duration);
                videoInfo.setStatus(VideoStatusEnum.STATUS2.getStatus());
                videoInfoPostMapper.updateByVideoId(videoInfo, videoInfoFile.getVideoId());
                return;
            }

            // 检查是否还有转码中的视频文件
            filePostQuery.setTransferResult(VideoFileTransferResultEnum.TRANSFER.getStatus());
            Integer transferCount = videoInfoFilePostMapper.selectCount(filePostQuery);
            if (transferCount == 0) {
                // 如果没有转码中的文件，计算总时长并更新视频状态为STATUS2
                Integer duration = videoInfoFilePostMapper.sumDuration(videoInfoFile.getVideoId());
                VideoInfoPost videoInfoPost = new VideoInfoPost();
                videoInfoPost.setStatus(VideoStatusEnum.STATUS2.getStatus());
                videoInfoPost.setDuration(duration);
                videoInfoPostMapper.updateByVideoId(videoInfoPost, videoInfoFile.getVideoId());
            }
        }
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void auditVideo(String videoId, Integer status, String reason) {
        VideoStatusEnum videoStatusEnum = VideoStatusEnum.getEnumByStatus(status);
        if (videoStatusEnum == null) {
            throw new BusinessException(ResponseCodeEnum.CODE_600);
        }
        VideoInfoPost videoInfoPost = new VideoInfoPost();
        videoInfoPost.setStatus(status);
        VideoInfoPostQuery videoInfoPostQuery = new VideoInfoPostQuery();
        videoInfoPostQuery.setStatus(VideoStatusEnum.STATUS2.getStatus()); // 防止并发，更新条件包含当前状态(STATUS2表示待审核) 避免重复审核或状态跳跃
        videoInfoPostQuery.setVideoId(videoId);
        Integer auditCount = videoInfoPostMapper.updateByParam(videoInfoPost, videoInfoPostQuery);
        if (auditCount == 0) {
            throw new BusinessException("审核失败");
        }
        VideoInfoFilePost videoInfoFilePost = new VideoInfoFilePost();
        videoInfoFilePost.setTransferResult(VideoFileUpdateTypeEnum.NO_UPDATE.getStatus());
        VideoInfoFilePostQuery filePostQuery = new VideoInfoFilePostQuery();
        filePostQuery.setVideoId(videoId);
        videoInfoFilePostMapper.updateByParam(videoInfoFilePost, filePostQuery);
        if (videoStatusEnum == VideoStatusEnum.STATUS4) {
            return;
        }
        //首次发布，奖励积分
        VideoInfoPost infoPost = videoInfoPostMapper.selectByVideoId(videoId);
        VideoInfoPost dbVideoInfo = videoInfoPostMapper.selectByVideoId(videoId);
        if (dbVideoInfo == null) {
            SysSettingDto sysSettingDto = redisComponent.getSysSettingDto();
            userInfoMapper.updateCoinCountInfo(infoPost.getUserId(), sysSettingDto.getPostVideoCoinCount());
        }
        //更新发布到正式表
        VideoInfo videoInfo = CopyTools.copy(infoPost, VideoInfo.class);
        videoInfoMapper.insertOrUpdate(videoInfo);

        //先删除旧文件信息
        VideoInfoFileQuery videoInfoFileQuery = new VideoInfoFileQuery();
        videoInfoFileQuery.setVideoId(videoId);
        videoInfoFileMapper.deleteByParam(videoInfoFileQuery);

        //从发布表查询并插入到正式表
        VideoInfoFilePostQuery videoInfoFilePostQuery = new VideoInfoFilePostQuery();
        videoInfoFilePostQuery.setVideoId(videoId);
        List<VideoInfoFilePost> videoInfoFilePostList = videoInfoFilePostMapper.selectList(videoInfoFilePostQuery);
        List<VideoInfoFile> videoInfoFiles = CopyTools.copyList(videoInfoFilePostList, VideoInfoFile.class);
        if (!videoInfoFiles.isEmpty()) {
            videoInfoFileMapper.insertBatch(videoInfoFiles);
        }

        //删除文件
        List<String> fileList = redisComponent.getDelFileList(videoId);
        if (fileList != null) {
            for (String filePath : fileList) {
                File file = new File(appConfig.getProjectFolder() + Constants.FILE_FOLDER + filePath);
                if (file.exists()) {
                    try {
                        FileUtils.deleteDirectory(file);
                    } catch (Exception e) {
                        log.error("删除文件失败", e);
                    }
                }
            }
        }
        redisComponent.cleanDelFileList(videoId);
        //将视频信息索引到Elasticsearch
        esSearchComponent.saveDoc(videoInfo);
    }

    private void converVideo2Ts(String completeVideo) {
        File videoFile = new File(completeVideo);
        File tsFolder = videoFile.getParentFile();
        String codec = fFmpegUtils.getVideoCodec(completeVideo);
        if (codec.equals(Constants.VIDEO_CODE_HEVC)) {
            //转码
            String tempFileName = completeVideo + Constants.VIDEO_CODE_TEMP_FILE_SUFFIX;
            new File(completeVideo).renameTo(new File(tempFileName));
            fFmpegUtils.convertHevc2Mp4(tempFileName, completeVideo);
            new File(tempFileName).delete();
        }
        fFmpegUtils.convertVideo2Ts(tsFolder, completeVideo);
        videoFile.delete();
    }

    private void union(String dirPath, String toFilePath, Boolean delSource) {
        File dir = new File(dirPath);
        if (!dir.exists()) {
            throw new BusinessException("目录不存在");
        }
        File fileList[] = dir.listFiles();
        File targetFile = new File(toFilePath);
        try (RandomAccessFile writeFile = new RandomAccessFile(targetFile, "rw")) {
            byte[] b = new byte[1024 * 10];
            for (int i = 0; i < fileList.length; i++) {
                int len = -1;
                File chunkFile = new File(dirPath + File.separator + i);
                RandomAccessFile readFile = null;
                try {
                    readFile = new RandomAccessFile(chunkFile, "r");
                    while ((len = readFile.read(b)) != -1) {
                        writeFile.write(b, 0, len);
                    }
                } catch (Exception e) {
                    log.error("文件合并失败", e);
                } finally {
                    readFile.close();
                }
            }
        } catch (Exception e) {
            throw new BusinessException("文件合并" + dirPath + "出错了");
        } finally {
            if (delSource) {
                for (int i = 0; i < fileList.length; i++) {
                    fileList[i].delete();
                }
            }
        }
    }

    private Boolean changeVideoInfo(VideoInfoPost videoInfoPost) {
        VideoInfoPost dbInfo = videoInfoPostMapper.selectByVideoId(videoInfoPost.getVideoId());
        if (!videoInfoPost.getVideoName().equals(dbInfo.getVideoName())
                || !videoInfoPost.getVideoCover().equals(dbInfo.getVideoCover())
                || !videoInfoPost.getIntroduction().equals(dbInfo.getIntroduction() == null ? "" : dbInfo.getIntroduction())
                || !videoInfoPost.getTags().equals(dbInfo.getTags())) {
            return true;
        } else {
            return false;
        }
    }
}
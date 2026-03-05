package com.easylive.entity.vo;

import com.easylive.entity.po.UserAction;
import com.easylive.entity.po.VideoComment;
import lombok.Data;

import java.util.List;
@Data
public class VideoCommentResultVo {
    private PaginationResultVO<VideoComment> commentData;
    private List<UserAction> userActionList;
}

package com.easylive.entity.vo;

import com.easylive.entity.po.VideoInfo;
import lombok.Data;

import java.util.List;

@Data
public class VideoInfoResultVo {
    private VideoInfo videoInfo;
    private List userActionList;

}

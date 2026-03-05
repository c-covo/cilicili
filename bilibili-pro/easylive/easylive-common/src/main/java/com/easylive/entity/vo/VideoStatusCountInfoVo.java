package com.easylive.entity.vo;

import lombok.Data;

@Data
public class VideoStatusCountInfoVo {
    private Integer auditPassCount;
    private Integer auditFailCount;
    private Integer inProgress;
}

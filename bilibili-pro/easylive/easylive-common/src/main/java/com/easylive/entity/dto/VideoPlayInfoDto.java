package com.easylive.entity.dto;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.Data;

import java.io.Serializable;

@JsonIgnoreProperties(ignoreUnknown = true)
@Data
public class VideoPlayInfoDto implements Serializable {
    private String videoId;
    private String userId;
    private Integer fileIndex;
}

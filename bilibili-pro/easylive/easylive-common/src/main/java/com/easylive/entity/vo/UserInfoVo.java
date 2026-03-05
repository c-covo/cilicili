package com.easylive.entity.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class UserInfoVo implements Serializable {
    /**
     * 用户id
     */
    private String userId;
    /**
     * 头像地址
     */
    private String avatar;

    /**
     * 昵称
     */
    private String nickName;
    /**
     * 0:女 1:男 2:未知
     */
    private Integer sex;
    /**
     * 个人简介
     */
    private String personIntroduction;
    /**
     * 空间公告
     */
    private String noticeInfo;

    /**
     * 最后登录IP
     */
    private String lastLoginIp;

    private Integer grade;
    private String birthday;
    private String school;
    private Integer fansCount;
    private Integer focusCount;
    private Integer likeCount;
    private Boolean haveFocus;
    private Integer playCount;
    private Integer theme;
}

package com.easylive.entity.enums;

public enum UserSexEnum {
    WOMAN(0,"女"),
    MAN(0,"男"),
    SECRECY(0,"保密");
    private Integer type;
    private String desc;

    UserSexEnum(Integer type, String desc) {
        this.type = type;
        this.desc = desc;
    }
    public static UserSexEnum getByType(Integer type){
        for (UserSexEnum userSexEnum : UserSexEnum.values()) {
            if (userSexEnum.type.equals(type)) {
                return userSexEnum;
            }
        }
        return null;
    }
    public Integer getType() {
        return type;
    }
    public String getDesc() {
        return desc;
    }
}

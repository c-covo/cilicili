package com.easylive.entity.enums;

public enum MessageReadTypeEnum {
    NO_READ(0, "未读"),
    READ(1, "已读");

    private final Integer type;
    private final String desc;

    MessageReadTypeEnum(Integer type, String desc) {
        this.type = type;
        this.desc = desc;
    }

    public Integer getType() {
        return type;
    }

    public String getDesc() {
        return desc;
    }

    public static MessageReadTypeEnum getByType(Integer type) {
        for (MessageReadTypeEnum readTypeEnum : MessageReadTypeEnum.values()) {
            if (readTypeEnum.getType().equals(type)) {
                return readTypeEnum;
            }
        }
        return null;
    }
}
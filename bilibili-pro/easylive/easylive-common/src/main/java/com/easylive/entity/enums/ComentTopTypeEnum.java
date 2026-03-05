package com.easylive.entity.enums;

public enum ComentTopTypeEnum {
    NO_TOP(0,"未置顶"),
    TOP(1,"置顶");

    private Integer type;
    private String desc;

    ComentTopTypeEnum(Integer type, String desc) {
        this.type = type;
        this.desc = desc;
    }
    public static ComentTopTypeEnum getByType(Integer type){
        for (ComentTopTypeEnum comentTopTypeEnum : ComentTopTypeEnum.values()) {
            if (comentTopTypeEnum.type.equals(type)) {
                return comentTopTypeEnum;
            }
        }
        return null;
    }
    public Integer getType() {
        return type;
    }

    public void setType(Integer type) {
        this.type = type;
    }
}

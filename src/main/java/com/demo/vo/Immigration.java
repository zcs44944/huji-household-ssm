package com.demo.vo;

import java.io.Serializable;

/**
 * 迁入（t_immigration表对应的Java实体类）
 */
public class Immigration implements Serializable {
    private Long id;//主键
    private String immigrationName;//姓名
    private String immigrationNo;//迁入编号
    private String immigrationTime;//迁入时间
    private String immigrationText;//备注

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }
    public String getImmigrationName() {
        return immigrationName;
    }

    public void setImmigrationName(String immigrationName) {
        this.immigrationName = immigrationName;
    }
    public String getImmigrationNo() {
        return immigrationNo;
    }

    public void setImmigrationNo(String immigrationNo) {
        this.immigrationNo = immigrationNo;
    }
    public String getImmigrationTime() {
        return immigrationTime;
    }

    public void setImmigrationTime(String immigrationTime) {
        this.immigrationTime = immigrationTime;
    }
    public String getImmigrationText() {
        return immigrationText;
    }

    public void setImmigrationText(String immigrationText) {
        this.immigrationText = immigrationText;
    }
}

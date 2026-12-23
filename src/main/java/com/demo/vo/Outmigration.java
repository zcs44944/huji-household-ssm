package com.demo.vo;

import java.io.Serializable;

/**
 * 迁出（t_outmigration表对应的Java实体类）
 */
public class Outmigration implements Serializable {
    private Long id;//主键
    private String outmigrationName;//姓名
    private String outmigrationSex;//性别:男/女
    private String outmigrationPrice;//迁出金额
    private String outmigrationPayway;//缴费方式
    private String outmigrationHandler;//收费人员
    private String outmigrationTime;//迁出时间
    private String immigrationText;//备注

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }
    public String getOutmigrationName() {
        return outmigrationName;
    }

    public void setOutmigrationName(String outmigrationName) {
        this.outmigrationName = outmigrationName;
    }
    public String getOutmigrationSex() {
        return outmigrationSex;
    }

    public void setOutmigrationSex(String outmigrationSex) {
        this.outmigrationSex = outmigrationSex;
    }
    public String getOutmigrationPrice() {
        return outmigrationPrice;
    }

    public void setOutmigrationPrice(String outmigrationPrice) {
        this.outmigrationPrice = outmigrationPrice;
    }
    public String getOutmigrationPayway() {
        return outmigrationPayway;
    }

    public void setOutmigrationPayway(String outmigrationPayway) {
        this.outmigrationPayway = outmigrationPayway;
    }
    public String getOutmigrationHandler() {
        return outmigrationHandler;
    }

    public void setOutmigrationHandler(String outmigrationHandler) {
        this.outmigrationHandler = outmigrationHandler;
    }
    public String getOutmigrationTime() {
        return outmigrationTime;
    }

    public void setOutmigrationTime(String outmigrationTime) {
        this.outmigrationTime = outmigrationTime;
    }
    public String getImmigrationText() {
        return immigrationText;
    }

    public void setImmigrationText(String immigrationText) {
        this.immigrationText = immigrationText;
    }
}

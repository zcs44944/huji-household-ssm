package com.demo.vo;

import java.io.Serializable;

/**
 * 户籍（t_household表对应的Java实体类）
 */
public class Household implements Serializable {
    private Long id;//主键
    private String householdName;//姓名
    private String householdSex;//性别:男/女
    private String householdPhone;//电话
    private String householdArea;//所在区
    private String householdHouseno;//房屋号
    private String householdUnit;//单元
    private String householdStyle;//户型

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }
    public String getHouseholdName() {
        return householdName;
    }

    public void setHouseholdName(String householdName) {
        this.householdName = householdName;
    }
    public String getHouseholdSex() {
        return householdSex;
    }

    public void setHouseholdSex(String householdSex) {
        this.householdSex = householdSex;
    }
    public String getHouseholdPhone() {
        return householdPhone;
    }

    public void setHouseholdPhone(String householdPhone) {
        this.householdPhone = householdPhone;
    }
    public String getHouseholdArea() {
        return householdArea;
    }

    public void setHouseholdArea(String householdArea) {
        this.householdArea = householdArea;
    }
    public String getHouseholdHouseno() {
        return householdHouseno;
    }

    public void setHouseholdHouseno(String householdHouseno) {
        this.householdHouseno = householdHouseno;
    }
    public String getHouseholdUnit() {
        return householdUnit;
    }

    public void setHouseholdUnit(String householdUnit) {
        this.householdUnit = householdUnit;
    }
    public String getHouseholdStyle() {
        return householdStyle;
    }

    public void setHouseholdStyle(String householdStyle) {
        this.householdStyle = householdStyle;
    }
}

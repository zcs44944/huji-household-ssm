package com.demo.service.impl;

import com.demo.dao.HouseholdMapper;
import com.demo.service.HouseholdService;
import com.demo.vo.Household;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.ObjectUtils;

import java.io.Serializable;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

/**
 * Household模块的Service层（业务层）的具体实现类，对HouseholdService接口中定义的抽象方法作出具体的功能实现
 */
@Service
public class HouseholdServiceImpl implements HouseholdService {

    @Autowired
    private HouseholdMapper householdMapper;


    //@Override
    public boolean insert(Household vo) {
        return this.householdMapper.doCreate(vo) == 1;
    }

    //@Override
    public boolean delete(Collection<Serializable> ids) {
        return ids.isEmpty() ? false : this.householdMapper.doRemoveBatch(ids) == ids.size();
    }

    //@Override
    public boolean update(Household vo) {
        return this.householdMapper.doUpdate(vo) == 1;
    }

    //@Override
    public Household get(Serializable id) {
        return this.householdMapper.findById(id);
    }

    //@Override
    public Map<String, Object> list(Map<String, Object> params) {
        Map<String, Object> resultMap = new HashMap();
        resultMap.put("totalCount", this.householdMapper.getAllCount(params));
        resultMap.put("list", this.householdMapper.findAllSplit(params));
        return resultMap;
    }
}

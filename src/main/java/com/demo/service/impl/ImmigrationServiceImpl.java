package com.demo.service.impl;

import com.demo.dao.ImmigrationMapper;
import com.demo.service.ImmigrationService;
import com.demo.vo.Immigration;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.ObjectUtils;

import java.io.Serializable;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

/**
 * Immigration模块的Service层（业务层）的具体实现类，对ImmigrationService接口中定义的抽象方法作出具体的功能实现
 */
@Service
public class ImmigrationServiceImpl implements ImmigrationService {

    @Autowired
    private ImmigrationMapper immigrationMapper;


    //@Override
    public boolean insert(Immigration vo) {
        return this.immigrationMapper.doCreate(vo) == 1;
    }

    //@Override
    public boolean delete(Collection<Serializable> ids) {
        return ids.isEmpty() ? false : this.immigrationMapper.doRemoveBatch(ids) == ids.size();
    }

    //@Override
    public boolean update(Immigration vo) {
        return this.immigrationMapper.doUpdate(vo) == 1;
    }

    //@Override
    public Immigration get(Serializable id) {
        return this.immigrationMapper.findById(id);
    }

    //@Override
    public Map<String, Object> list(Map<String, Object> params) {
        Map<String, Object> resultMap = new HashMap();
        resultMap.put("totalCount", this.immigrationMapper.getAllCount(params));
        resultMap.put("list", this.immigrationMapper.findAllSplit(params));
        return resultMap;
    }
}

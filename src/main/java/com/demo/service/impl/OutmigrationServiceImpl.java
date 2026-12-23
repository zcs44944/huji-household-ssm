package com.demo.service.impl;

import com.demo.dao.OutmigrationMapper;
import com.demo.service.OutmigrationService;
import com.demo.vo.Outmigration;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.ObjectUtils;

import java.io.Serializable;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

/**
 * Outmigration模块的Service层（业务层）的具体实现类，对OutmigrationService接口中定义的抽象方法作出具体的功能实现
 */
@Service
public class OutmigrationServiceImpl implements OutmigrationService {

    @Autowired
    private OutmigrationMapper outmigrationMapper;


    //@Override
    public boolean insert(Outmigration vo) {
        return this.outmigrationMapper.doCreate(vo) == 1;
    }

    //@Override
    public boolean delete(Collection<Serializable> ids) {
        return ids.isEmpty() ? false : this.outmigrationMapper.doRemoveBatch(ids) == ids.size();
    }

    //@Override
    public boolean update(Outmigration vo) {
        return this.outmigrationMapper.doUpdate(vo) == 1;
    }

    //@Override
    public Outmigration get(Serializable id) {
        return this.outmigrationMapper.findById(id);
    }

    //@Override
    public Map<String, Object> list(Map<String, Object> params) {
        Map<String, Object> resultMap = new HashMap();
        resultMap.put("totalCount", this.outmigrationMapper.getAllCount(params));
        resultMap.put("list", this.outmigrationMapper.findAllSplit(params));
        return resultMap;
    }
}

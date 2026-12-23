package com.demo.service.impl;

import com.demo.dao.FeedbackMapper;
import com.demo.service.FeedbackService;
import com.demo.vo.Feedback;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.ObjectUtils;

import java.io.Serializable;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

/**
 * Feedback模块的Service层（业务层）的具体实现类，对FeedbackService接口中定义的抽象方法作出具体的功能实现
 */
@Service
public class FeedbackServiceImpl implements FeedbackService {

    @Autowired
    private FeedbackMapper feedbackMapper;


    //@Override
    public boolean insert(Feedback vo) {
        return this.feedbackMapper.doCreate(vo) == 1;
    }

    //@Override
    public boolean delete(Collection<Serializable> ids) {
        return ids.isEmpty() ? false : this.feedbackMapper.doRemoveBatch(ids) == ids.size();
    }

    //@Override
    public boolean update(Feedback vo) {
        return this.feedbackMapper.doUpdate(vo) == 1;
    }

    //@Override
    public Feedback get(Serializable id) {
        return this.feedbackMapper.findById(id);
    }

    //@Override
    public Map<String, Object> list(Map<String, Object> params) {
        Map<String, Object> resultMap = new HashMap();
        resultMap.put("totalCount", this.feedbackMapper.getAllCount(params));
        resultMap.put("list", this.feedbackMapper.findAllSplit(params));
        return resultMap;
    }
}

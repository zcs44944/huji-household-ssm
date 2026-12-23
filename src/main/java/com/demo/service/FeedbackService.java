package com.demo.service;

import com.demo.vo.Feedback;

import java.io.Serializable;
import java.util.Collection;
import java.util.Map;

/**
 * Feedback模块的Service层（业务层）接口，提供业务方法的抽象
 */
public interface FeedbackService {
    /**
     * 增加反馈
     *
     * @param vo
     * @return
     */
    boolean insert(Feedback vo);

    /**
     * 删除反馈
     *
     * @param ids
     * @return
     */
    boolean delete(Collection<Serializable> ids);

    /**
     * 修改反馈
     *
     * @param vo
     * @return
     */
    boolean update(Feedback vo);

    /**
     * 根据主键Id查询反馈详情
     *
     * @param id
     * @return
     */
    Feedback get(Serializable id);

    /**
     * 根据条件查询反馈的列表与数量
     *
     * @param params
     * @return
     */
    Map<String, Object> list(Map<String, Object> params);
}

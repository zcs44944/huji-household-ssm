package com.demo.dao;

import com.demo.vo.Feedback;
import org.apache.ibatis.annotations.Mapper;

import java.io.Serializable;
import java.util.Collection;
import java.util.List;
import java.util.Map;

/**
 * Feedback模块的DAO层（数据层）接口，提供增删改查等数据库操作的方法抽象
 */
@Mapper
public interface FeedbackMapper {
    /**
     * 增加反馈表记录
     *
     * @param vo
     * @return
     */
    int doCreate(Feedback vo);

    /**
     * 根据主键id的集合，批量删除对应的反馈表记录
     *
     * @param ids
     * @return
     */
    int doRemoveBatch(Collection<Serializable> ids);

    /**
     * 更新反馈表记录
     *
     * @param vo
     * @return
     */
    int doUpdate(Feedback vo);

    /**
     * 根据主键id获取反馈表记录的详情
     *
     * @param id
     * @return
     */
    Feedback findById(Serializable id);

    /**
     * 根据条件查询反馈表集合
     *
     * @param params
     * @return
     */
    List<Feedback> findAllSplit(Map<String, Object> params);

    /**
     * 根据条件查询反馈数量
     *
     * @param params
     * @return
     */
    Integer getAllCount(Map<String, Object> params);
}

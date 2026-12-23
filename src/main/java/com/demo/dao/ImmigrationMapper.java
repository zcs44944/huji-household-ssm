package com.demo.dao;

import com.demo.vo.Immigration;
import org.apache.ibatis.annotations.Mapper;

import java.io.Serializable;
import java.util.Collection;
import java.util.List;
import java.util.Map;

/**
 * Immigration模块的DAO层（数据层）接口，提供增删改查等数据库操作的方法抽象
 */
@Mapper
public interface ImmigrationMapper {
    /**
     * 增加迁入表记录
     *
     * @param vo
     * @return
     */
    int doCreate(Immigration vo);

    /**
     * 根据主键id的集合，批量删除对应的迁入表记录
     *
     * @param ids
     * @return
     */
    int doRemoveBatch(Collection<Serializable> ids);

    /**
     * 更新迁入表记录
     *
     * @param vo
     * @return
     */
    int doUpdate(Immigration vo);

    /**
     * 根据主键id获取迁入表记录的详情
     *
     * @param id
     * @return
     */
    Immigration findById(Serializable id);

    /**
     * 根据条件查询迁入表集合
     *
     * @param params
     * @return
     */
    List<Immigration> findAllSplit(Map<String, Object> params);

    /**
     * 根据条件查询迁入数量
     *
     * @param params
     * @return
     */
    Integer getAllCount(Map<String, Object> params);
}

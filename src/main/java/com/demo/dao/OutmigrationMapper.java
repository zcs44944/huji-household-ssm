package com.demo.dao;

import com.demo.vo.Outmigration;
import org.apache.ibatis.annotations.Mapper;

import java.io.Serializable;
import java.util.Collection;
import java.util.List;
import java.util.Map;

/**
 * Outmigration模块的DAO层（数据层）接口，提供增删改查等数据库操作的方法抽象
 */
@Mapper
public interface OutmigrationMapper {
    /**
     * 增加迁出表记录
     *
     * @param vo
     * @return
     */
    int doCreate(Outmigration vo);

    /**
     * 根据主键id的集合，批量删除对应的迁出表记录
     *
     * @param ids
     * @return
     */
    int doRemoveBatch(Collection<Serializable> ids);

    /**
     * 更新迁出表记录
     *
     * @param vo
     * @return
     */
    int doUpdate(Outmigration vo);

    /**
     * 根据主键id获取迁出表记录的详情
     *
     * @param id
     * @return
     */
    Outmigration findById(Serializable id);

    /**
     * 根据条件查询迁出表集合
     *
     * @param params
     * @return
     */
    List<Outmigration> findAllSplit(Map<String, Object> params);

    /**
     * 根据条件查询迁出数量
     *
     * @param params
     * @return
     */
    Integer getAllCount(Map<String, Object> params);
}

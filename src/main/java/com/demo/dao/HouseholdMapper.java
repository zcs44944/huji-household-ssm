package com.demo.dao;

import com.demo.vo.Household;
import org.apache.ibatis.annotations.Mapper;

import java.io.Serializable;
import java.util.Collection;
import java.util.List;
import java.util.Map;

/**
 * Household模块的DAO层（数据层）接口，提供增删改查等数据库操作的方法抽象
 */
@Mapper
public interface HouseholdMapper {
    /**
     * 增加户籍表记录
     *
     * @param vo
     * @return
     */
    int doCreate(Household vo);

    /**
     * 根据主键id的集合，批量删除对应的户籍表记录
     *
     * @param ids
     * @return
     */
    int doRemoveBatch(Collection<Serializable> ids);

    /**
     * 更新户籍表记录
     *
     * @param vo
     * @return
     */
    int doUpdate(Household vo);

    /**
     * 根据主键id获取户籍表记录的详情
     *
     * @param id
     * @return
     */
    Household findById(Serializable id);

    /**
     * 根据条件查询户籍表集合
     *
     * @param params
     * @return
     */
    List<Household> findAllSplit(Map<String, Object> params);

    /**
     * 根据条件查询户籍数量
     *
     * @param params
     * @return
     */
    Integer getAllCount(Map<String, Object> params);
}

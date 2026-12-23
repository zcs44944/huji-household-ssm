package com.demo.service;

import com.demo.vo.Household;

import java.io.Serializable;
import java.util.Collection;
import java.util.Map;

/**
 * Household模块的Service层（业务层）接口，提供业务方法的抽象
 */
public interface HouseholdService {
    /**
     * 增加户籍
     *
     * @param vo
     * @return
     */
    boolean insert(Household vo);

    /**
     * 删除户籍
     *
     * @param ids
     * @return
     */
    boolean delete(Collection<Serializable> ids);

    /**
     * 修改户籍
     *
     * @param vo
     * @return
     */
    boolean update(Household vo);

    /**
     * 根据主键Id查询户籍详情
     *
     * @param id
     * @return
     */
    Household get(Serializable id);

    /**
     * 根据条件查询户籍的列表与数量
     *
     * @param params
     * @return
     */
    Map<String, Object> list(Map<String, Object> params);
}

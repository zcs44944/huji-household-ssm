package com.demo.service;

import com.demo.vo.Outmigration;

import java.io.Serializable;
import java.util.Collection;
import java.util.Map;

/**
 * Outmigration模块的Service层（业务层）接口，提供业务方法的抽象
 */
public interface OutmigrationService {
    /**
     * 增加迁出
     *
     * @param vo
     * @return
     */
    boolean insert(Outmigration vo);

    /**
     * 删除迁出
     *
     * @param ids
     * @return
     */
    boolean delete(Collection<Serializable> ids);

    /**
     * 修改迁出
     *
     * @param vo
     * @return
     */
    boolean update(Outmigration vo);

    /**
     * 根据主键Id查询迁出详情
     *
     * @param id
     * @return
     */
    Outmigration get(Serializable id);

    /**
     * 根据条件查询迁出的列表与数量
     *
     * @param params
     * @return
     */
    Map<String, Object> list(Map<String, Object> params);
}

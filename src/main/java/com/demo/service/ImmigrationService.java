package com.demo.service;

import com.demo.vo.Immigration;

import java.io.Serializable;
import java.util.Collection;
import java.util.Map;

/**
 * Immigration模块的Service层（业务层）接口，提供业务方法的抽象
 */
public interface ImmigrationService {
    /**
     * 增加迁入
     *
     * @param vo
     * @return
     */
    boolean insert(Immigration vo);

    /**
     * 删除迁入
     *
     * @param ids
     * @return
     */
    boolean delete(Collection<Serializable> ids);

    /**
     * 修改迁入
     *
     * @param vo
     * @return
     */
    boolean update(Immigration vo);

    /**
     * 根据主键Id查询迁入详情
     *
     * @param id
     * @return
     */
    Immigration get(Serializable id);

    /**
     * 根据条件查询迁入的列表与数量
     *
     * @param params
     * @return
     */
    Map<String, Object> list(Map<String, Object> params);
}

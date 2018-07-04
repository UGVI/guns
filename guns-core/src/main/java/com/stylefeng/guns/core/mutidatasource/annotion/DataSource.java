package com.stylefeng.guns.core.mutidatasource.annotion;

import java.lang.annotation.*;

/**
* @Description: 多数据源标识
* @author chenchen
* @date 2018/7/4 11:17
*/
@Inherited
@Retention(RetentionPolicy.RUNTIME)
@Target({ ElementType.METHOD, ElementType.TYPE })
@Documented
public @interface DataSource {

	String name() default "";
}

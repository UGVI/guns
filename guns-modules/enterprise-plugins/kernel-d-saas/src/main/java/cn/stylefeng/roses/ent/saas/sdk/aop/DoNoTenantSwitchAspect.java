package cn.stylefeng.roses.ent.saas.sdk.aop;

import cn.stylefeng.roses.kernel.db.mp.tenant.context.TenantSwitchContext;
import cn.stylefeng.roses.kernel.rule.constants.ProjectAopSortConstants;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.springframework.core.Ordered;
import org.springframework.stereotype.Component;

/**
 * 不进行租户切换的AOP逻辑
 *
 * @author fengshuonan
 * @since 2025/5/6 15:30
 */
@Aspect
@Component
public class DoNoTenantSwitchAspect implements Ordered {

    /**
     * 切分sys_app表的模块
     */
    @Pointcut("execution(* cn.stylefeng.roses.kernel.sys.modular.app.service.*.*(..))")
    public void appServicePointcut() {
    }

    /**
     * 切分sys_config表的模块
     */
    @Pointcut("execution(* cn.stylefeng.roses.kernel.config.modular.service.*.*(..))")
    public void configServicePointcut() {
    }

    /**
     * 切分sys_database_info表的模块
     */
    @Pointcut("execution(* cn.stylefeng.roses.kernel.dsctn.modular.service.*.*(..))")
    public void dsctnServicePointcut() {
    }

    /**
     * 针对sys_menu的业务和sys_menu_options的业务
     */
    @Pointcut("execution(* cn.stylefeng.roses.kernel.sys.modular.menu.service.*.*(..))")
    public void menuServicePointcut() {
    }

    /**
     * 针对资源模块放开过滤
     */
    @Pointcut("execution(* cn.stylefeng.roses.kernel.sys.modular.resource.service.*.*(..))")
    public void resourceServicePointcut() {
    }

    /**
     * 针对定时任务模块
     */
    @Pointcut("execution(* cn.stylefeng.roses.kernel.timer.modular.service.*.*(..))")
    public void timerServicePointcut() {
    }

    /**
     * 定义一个联合切入点，将上述三个包的方法都纳入切面范围
     */
    @Pointcut("appServicePointcut() || configServicePointcut() || dsctnServicePointcut() || menuServicePointcut() || resourceServicePointcut() || timerServicePointcut()")
    public void allServicePointcut() {
    }

    /**
     * 制定这个切面，不进行租户切换
     *
     * @author fengshuonan
     * @since 2025/5/6 15:36
     */
    @Around("allServicePointcut()")
    public Object doNoSwitchTenantAndProceed(ProceedingJoinPoint joinPoint) throws Throwable {
        return TenantSwitchContext.me().doNoTenantChange(() -> {
            try {
                return joinPoint.proceed();
            } catch (Throwable e) {
                throw new RuntimeException(e);
            }
        });
    }

    @Override
    public int getOrder() {
        return ProjectAopSortConstants.TENANT_DO_NO_TENANT_CHANGE_AOP;
    }

}
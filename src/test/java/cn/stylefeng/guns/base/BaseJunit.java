package cn.stylefeng.guns.base;

import cn.stylefeng.guns.GunsApplication;
import cn.stylefeng.guns.core.util.JwtTokenUtil;
import org.junit.Before;
import org.junit.runner.RunWith;
import org.mockito.MockitoAnnotations;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit4.SpringRunner;
import org.springframework.test.context.web.WebAppConfiguration;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.context.WebApplicationContext;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;


/**
 * 基础测试类
 *
 * @author stylefeng, zhoyq
 * @Date 2017/5/21 16:10
 */
@RunWith(SpringRunner.class)
@SpringBootTest(classes = GunsApplication.class)
@WebAppConfiguration
@Transactional //打开的话测试之后数据可自动回滚
public class BaseJunit {

    @Autowired
    WebApplicationContext webApplicationContext;

    protected MockMvc mockMvc;

    protected String token;

    protected String username = "admin";
    protected String guestName = "user";
    protected String password = "111111";

    protected <T> void testGetSetToStringHashEq(Class<T> clazz) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Method[] declaredMethods = clazz.getDeclaredMethods();
        T t = clazz.newInstance();
        for(Method method: declaredMethods){
            if(method.getName().startsWith("get")){
                method.invoke(t);
            }else if(method.getName().equals("equals")){
                method.invoke(t,clazz.newInstance());
            }else if(method.getName().equals("hashCode")){
                method.invoke(t);
            }else if(method.getName().equals("toString")){
                method.invoke(t);
            }else if(method.getName().startsWith("set")){
                Class<?>[] parameterTypes = method.getParameterTypes();
                Object[] params = new Object[parameterTypes.length];
                for(int i=0;i<params.length;i++){
                    params[i] = null;
                }
                method.invoke(t, params);
            }
        }
    }

    @Before
    public void setupMockMvc() {
        mockMvc = MockMvcBuilders.webAppContextSetup(webApplicationContext).build();
        MockitoAnnotations.initMocks(this);
    }

    @Before
    public void initDatabase() {
    }

    @Before
    public void initToken() {
        this.token = "Bearer " + JwtTokenUtil.generateToken("1");
    }
}

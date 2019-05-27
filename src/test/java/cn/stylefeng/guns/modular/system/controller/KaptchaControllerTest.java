package cn.stylefeng.guns.modular.system.controller;

import com.google.code.kaptcha.Producer;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.config.properties.GunsProperties;
import org.junit.Test;
import org.springframework.boot.test.mock.mockito.MockBean;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.FileInputStream;

import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.BDDMockito.given;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.handler;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-24
 */
public class KaptchaControllerTest extends BaseJunit {

    @MockBean
    private GunsProperties gunsProperties;

    @MockBean
    private Producer producer;

    @Test
    public void index() throws Exception {

        String userDir = System.getProperty("user.dir");

        given(producer.createText()).willReturn("1234");
        given(producer.createImage(anyString()))
                .willReturn(ImageIO.read(new FileInputStream(
                        userDir + "/src/main/webapp/assets/common/images/head.png")));

        mockMvc.perform( get("/kaptcha") )
                .andExpect(handler().handlerType(KaptchaController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void renderPicture() throws Exception {

        String userDir = System.getProperty("user.dir");

        given(gunsProperties.getFileUploadPath()).willReturn(userDir + "/src/main/webapp/assets/common/images/");

        mockMvc.perform( get("/kaptcha/bg_login.png") )
                .andExpect(handler().handlerType(KaptchaController.class))
                .andExpect(handler().methodName("renderPicture"))
                .andExpect(status().isOk());

        // 找不到文件的时候

        mockMvc.perform( get("/kaptcha/test.png") )
                .andExpect(handler().handlerType(KaptchaController.class))
                .andExpect(handler().methodName("renderPicture"))
                .andExpect(status().is3xxRedirection());
    }
}

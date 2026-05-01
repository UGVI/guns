package cn.stylefeng.roses.kernel.manage.pojo.response;

import lombok.AllArgsConstructor;
import lombok.Data;

/**
 * 公钥私钥对
 *
 * @author fengshuonan
 * @since 2023/10/24 21:16
 */
@Data
@AllArgsConstructor
public class KeyPair {

    /**
     * 公钥
     */
    private String publicKey;

    /**
     * 私钥
     */
    private String privateKey;

}

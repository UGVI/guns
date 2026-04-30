package cn.stylefeng.roses.kernel.scanner.devops;

import cn.hutool.core.convert.Convert;
import cn.hutool.core.io.IoUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.http.ContentType;
import cn.hutool.http.HttpRequest;
import cn.hutool.http.HttpResponse;
import cn.hutool.http.HttpUtil;
import cn.stylefeng.roses.kernel.jwt.JwtTokenOperator;
import cn.stylefeng.roses.kernel.jwt.api.pojo.config.JwtConfig;
import cn.stylefeng.roses.kernel.rule.pojo.response.ResponseData;
import cn.stylefeng.roses.kernel.rule.util.GzipUtil;
import cn.stylefeng.roses.kernel.scanner.api.DevOpsReportApi;
import cn.stylefeng.roses.kernel.scanner.api.constants.ScannerConstants;
import cn.stylefeng.roses.kernel.scanner.api.exception.ScannerException;
import cn.stylefeng.roses.kernel.scanner.api.exception.enums.DevOpsExceptionEnum;
import cn.stylefeng.roses.kernel.scanner.api.pojo.devops.DevOpsReportProperties;
import cn.stylefeng.roses.kernel.scanner.api.pojo.devops.DevOpsReportResourceParam;
import cn.stylefeng.roses.kernel.scanner.api.pojo.resource.SysResourcePersistencePojo;
import com.alibaba.fastjson.JSON;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;

/**
 * 运维平台资源汇报过程（支持HTTP压缩）
 *
 * @author fengshuonan
 * @since 2022/4/2 14:38
 */
public class DefaultDevOpsReportImpl implements DevOpsReportApi {

    @Override
    public void reportResources(DevOpsReportProperties devOpsReportProperties, List<SysResourcePersistencePojo> sysResourcePersistencePojoList) {

        // 去掉请求地址结尾的左斜杠
        String serverHost = devOpsReportProperties.getServerHost();
        if (StrUtil.endWith(serverHost, "/")) {
            serverHost = StrUtil.removeSuffix(serverHost, "/");
        }

        // 组装请求DevOps平台的地址
        String devopsReportUrl = serverHost + ScannerConstants.DEVOPS_REQUEST_PATH;

        // jwt token生成
        String projectInteractionSecretKey = devOpsReportProperties.getProjectInteractionSecretKey();
        Long tokenValidityPeriodSeconds = devOpsReportProperties.getTokenValidityPeriodSeconds();
        JwtConfig jwtConfig = new JwtConfig();
        jwtConfig.setJwtSecret(projectInteractionSecretKey);
        jwtConfig.setExpiredSeconds(ObjectUtil.isNotEmpty(tokenValidityPeriodSeconds) ? tokenValidityPeriodSeconds : ScannerConstants.DEVOPS_REPORT_TIMEOUT_SECONDS);
        JwtTokenOperator jwtTokenOperator = new JwtTokenOperator(jwtConfig);
        String jwtToken = jwtTokenOperator.generateToken(new HashMap<>());

        // 组装请求参数
        DevOpsReportResourceParam devOpsReportResourceParam = new DevOpsReportResourceParam(
                devOpsReportProperties.getProjectUniqueCode(), jwtToken, sysResourcePersistencePojoList, devOpsReportProperties.getFieldMetadataClassPath());

        // ========== 汇报资源信息，请求体Gzip压缩 ==========
        String requestJson = JSON.toJSONString(devOpsReportResourceParam);
        byte[] compressedData;
        try {
            compressedData = GzipUtil.gzipCompress(requestJson.getBytes(StandardCharsets.UTF_8));
        } catch (IOException e) {
            throw new ScannerException(DevOpsExceptionEnum.REQUEST_COMPRESS_ERROR, e);
        }

        // 构建POST请求并设置压缩相关头信息
        HttpRequest httpRequest = HttpUtil.createPost(devopsReportUrl);

        // 设置请求体为压缩后的数据
        httpRequest.body(compressedData);

        // 告诉服务端请求体是Gzip压缩的
        httpRequest.header("Content-Encoding", "gzip");

        // 声明原始数据类型是JSON
        httpRequest.header("Content-Type", ContentType.JSON.getValue());

        // 设置超时时间
        httpRequest.setConnectionTimeout(Convert.toInt(ScannerConstants.DEVOPS_REPORT_CONNECTION_TIMEOUT_SECONDS * 1000));
        httpRequest.setReadTimeout(Convert.toInt(ScannerConstants.DEVOPS_REPORT_TIMEOUT_SECONDS * 1000));

        ResponseData<?> responseData = null;
        HttpResponse execute = null;

        try {
            execute = httpRequest.execute();

            // 解压响应数据
            String body;
            if ("gzip".equalsIgnoreCase(execute.header("Content-Encoding"))) {
                body = GzipUtil.gzipDecompress(execute.bodyBytes());
            }
            // 未压缩则直接读取
            else {
                body = execute.body();
            }

            if (StrUtil.isEmpty(body)) {
                throw new ScannerException(DevOpsExceptionEnum.HTTP_RESPONSE_EMPTY);
            }

            responseData = JSON.parseObject(body, ResponseData.class);
        } catch (IOException e) {
            throw new ScannerException(DevOpsExceptionEnum.HTTP_RESPONSE_ERROR, "响应数据解压失败：" + e.getMessage());
        } finally {
            // 关闭响应流
            IoUtil.close(execute);
        }

        // 返回结果为空
        if (responseData == null) {
            throw new ScannerException(DevOpsExceptionEnum.HTTP_RESPONSE_EMPTY);
        }
        // 返回失败
        if (!responseData.getSuccess()) {
            throw new ScannerException(DevOpsExceptionEnum.HTTP_RESPONSE_ERROR, responseData.getMessage());
        }
    }

}
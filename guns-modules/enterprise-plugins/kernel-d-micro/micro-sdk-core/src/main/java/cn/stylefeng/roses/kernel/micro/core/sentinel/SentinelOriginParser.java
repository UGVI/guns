package cn.stylefeng.roses.kernel.micro.core.sentinel;

import cn.hutool.core.util.StrUtil;
import com.alibaba.csp.sentinel.adapter.spring.webmvc_v6x.callback.RequestOriginParser;
import jakarta.servlet.http.HttpServletRequest;

/**
 * 请求来源的的获取，两种方式，第一种根据参数，第二种根据header
 *
 * @author fengshuonan
 * @date 2019/9/1 16:42
 */
public class SentinelOriginParser implements RequestOriginParser {

    @Override
    public String parseOrigin(HttpServletRequest request) {

        //根据parameter参数来判断来源
        String origin = request.getParameter("S-Origin");
        if (StrUtil.isNotEmpty(origin)) {
            return origin;
        }

        //根据header来判断来源
        String header = request.getHeader("S-Origin");
        if (StrUtil.isNotEmpty(header)) {
            return header;
        }

        //来源没有则返回default
        return "default";
    }

}

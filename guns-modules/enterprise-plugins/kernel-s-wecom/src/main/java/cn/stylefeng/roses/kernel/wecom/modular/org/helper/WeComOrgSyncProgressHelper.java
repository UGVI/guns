package cn.stylefeng.roses.kernel.wecom.modular.org.helper;

import cn.stylefeng.roses.kernel.wecom.modular.org.enums.WeComOrgSyncEventTypeEnum;
import cn.stylefeng.roses.kernel.wecom.modular.org.pojo.WeComOrgSyncEvent;
import com.alibaba.fastjson.JSON;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.IOException;

/**
 * 企业微信部门同步 SSE 进度推送工具
 *
 * @author fengshuonan
 * @since 2026/06/28 10:00
 */
@Slf4j
public class WeComOrgSyncProgressHelper {

    private WeComOrgSyncProgressHelper() {
    }

    /**
     * 推送同步进度事件
     *
     * @param emitter   SSE 连接
     * @param eventType 事件类型
     * @param message   描述信息
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    public static void send(SseEmitter emitter, WeComOrgSyncEventTypeEnum eventType, String message) {
        send(emitter, eventType, message, null, null, null);
    }

    /**
     * 推送带进度与附加数据的同步事件
     *
     * @param emitter   SSE 连接
     * @param eventType 事件类型
     * @param message   描述信息
     * @param current   当前进度
     * @param total     总进度
     * @param data      附加数据
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    public static void send(SseEmitter emitter, WeComOrgSyncEventTypeEnum eventType, String message,
                            Integer current, Integer total, Object data) {
        if (emitter == null) {
            return;
        }
        WeComOrgSyncEvent event = new WeComOrgSyncEvent();
        event.setEventType(eventType.getCode());
        event.setMessage(message);
        event.setCurrent(current);
        event.setTotal(total);
        event.setData(data);
        try {
            emitter.send(SseEmitter.event()
                    .name("sync")
                    .data(JSON.toJSONString(event)));
        } catch (IOException | IllegalStateException ex) {
            log.warn("企业微信部门同步 SSE 推送失败，eventType={}，message={}", eventType.getMessage(), message, ex);
        }
    }

}

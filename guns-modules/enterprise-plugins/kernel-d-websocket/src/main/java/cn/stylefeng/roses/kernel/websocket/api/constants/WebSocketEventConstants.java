package cn.stylefeng.roses.kernel.websocket.api.constants;

/**
 * websocket发布事件的常量
 *
 * @author fengshuonan
 * @since 2024/1/15 0:25
 */
public interface WebSocketEventConstants {

    /**
     * 开启事件的编码
     */
    String EVENT_TYPE_OPEN = "open";

    /**
     * 关闭事件的编码
     */
    String EVENT_TYPE_CLOSE = "close";

    /**
     * 发送消息事件的编码
     */
    String EVENT_TYPE_MESSAGE = "message";

}

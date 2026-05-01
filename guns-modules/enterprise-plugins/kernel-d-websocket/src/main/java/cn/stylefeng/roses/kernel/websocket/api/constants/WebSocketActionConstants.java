package cn.stylefeng.roses.kernel.websocket.api.constants;

/**
 * Redis的Action的Bean名称常量
 *
 * @author fengshuonan
 * @since 2024-01-19 14:34
 */
public interface WebSocketActionConstants {

    /**
     * 删除redis缓存的监听器Bean名称
     */
    String REMOVE_ACTION_BEAN_NAME = "RemoveAction";

    /**
     * 发送Redis消息的Bean的名称
     */
    String SEND_MESSAGE_ACTION_BEAN_NAME = "SendMessageAction";

}

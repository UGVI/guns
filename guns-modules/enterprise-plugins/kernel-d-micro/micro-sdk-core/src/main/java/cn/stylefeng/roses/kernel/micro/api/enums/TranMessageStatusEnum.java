package cn.stylefeng.roses.kernel.micro.api.enums;

import lombok.Getter;

/**
 * 消息发送状态，用于micro-project-tran-message项目
 *
 * @author stylefeng
 * @date 2018/4/16 22:31
 */
@Getter
public enum TranMessageStatusEnum {

    WAIT_VERIFY("待确认"),

    SENDING("发送中");

    private final String desc;

    TranMessageStatusEnum(String desc) {
        this.desc = desc;
    }

}

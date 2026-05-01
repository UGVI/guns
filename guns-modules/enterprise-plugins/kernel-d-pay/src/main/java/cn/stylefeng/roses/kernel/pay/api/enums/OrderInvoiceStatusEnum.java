package cn.stylefeng.roses.kernel.pay.api.enums;

import lombok.Getter;

/**
 * 订单开票状态：1-申请中，2-已开票
 *
 * @author fengshuonan
 * @since 2024/6/24 15:50
 */
@Getter
public enum OrderInvoiceStatusEnum {

    /**
     * 申请中
     */
    APPLYING(1),

    /**
     * 已开票
     */
    ALREADY_PUBLISH(2);

    private final Integer code;

    OrderInvoiceStatusEnum(Integer code) {
        this.code = code;
    }

}

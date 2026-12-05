package com.ucampus.service.payment;

import com.ucampus.entity.Order;
import com.ucampus.entity.enums.PaymentMethod;
import com.ucampus.entity.enums.PaymentStatus;
import com.ucampus.exception.BadRequestException;
import org.springframework.stereotype.Component;

@Component
public class CashOnPickupPaymentGateway implements PaymentGateway {

    @Override
    public PaymentMethod supportedMethod() {
        return PaymentMethod.CASH_ON_PICKUP;
    }

    @Override
    public PaymentResult initiate(Order order) {
        return new PaymentResult(
                PaymentStatus.PENDING,
                "COP-" + order.getOrderNumber(),
                null,
                "Pay cash at the canteen counter on pickup"
        );
    }

    @Override
    public PaymentResult verify(Order order, String providerReference, boolean success) {
        throw new BadRequestException("Cash on pickup payments are settled at the counter");
    }
}

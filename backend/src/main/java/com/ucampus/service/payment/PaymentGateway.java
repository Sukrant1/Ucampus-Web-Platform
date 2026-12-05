package com.ucampus.service.payment;

import com.ucampus.entity.Order;
import com.ucampus.entity.enums.PaymentMethod;

public interface PaymentGateway {

    PaymentMethod supportedMethod();

    PaymentResult initiate(Order order);

    PaymentResult verify(Order order, String providerReference, boolean success);
}

package com.ucampus.service.payment;

import com.ucampus.entity.Order;
import com.ucampus.entity.enums.PaymentMethod;
import com.ucampus.entity.enums.PaymentStatus;
import java.time.Instant;
import java.util.UUID;
import org.springframework.stereotype.Component;

@Component
public class MockOnlinePaymentGateway implements PaymentGateway {

    @Override
    public PaymentMethod supportedMethod() {
        return PaymentMethod.MOCK_ONLINE;
    }

    @Override
    public PaymentResult initiate(Order order) {
        String ref = "MOCK-" + UUID.randomUUID().toString().replace("-", "").substring(0, 12).toUpperCase();
        return new PaymentResult(
                PaymentStatus.PENDING,
                ref,
                null,
                "Online payment initiated. Complete verification to confirm."
        );
    }

    @Override
    public PaymentResult verify(Order order, String providerReference, boolean success) {
        if (success) {
            return new PaymentResult(
                    PaymentStatus.SUCCESS,
                    providerReference,
                    Instant.now(),
                    "Payment verified successfully"
            );
        }
        return new PaymentResult(
                PaymentStatus.FAILED,
                providerReference,
                null,
                "Payment verification failed"
        );
    }
}

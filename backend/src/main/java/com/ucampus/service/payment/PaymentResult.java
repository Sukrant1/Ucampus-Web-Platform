package com.ucampus.service.payment;

import com.ucampus.entity.enums.PaymentStatus;
import java.time.Instant;

public record PaymentResult(
        PaymentStatus status,
        String providerReference,
        Instant paidAt,
        String message
) {
}

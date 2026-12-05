package com.ucampus.dto.order;

import com.ucampus.entity.enums.PaymentMethod;
import com.ucampus.entity.enums.PaymentStatus;
import java.math.BigDecimal;
import java.time.Instant;

public record PaymentSummaryResponse(
        Long id,
        PaymentMethod paymentMethod,
        PaymentStatus paymentStatus,
        BigDecimal amount,
        String providerReference,
        Instant paidAt
) {
}

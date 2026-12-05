package com.ucampus.dto.payment;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record VerifyPaymentRequest(
        @NotNull(message = "Order ID is required")
        Long orderId,

        @NotBlank(message = "Provider reference is required")
        String providerReference,

        boolean success,
        String razorpayPaymentId,
        String razorpaySignature
) {
    public VerifyPaymentRequest(Long orderId, String providerReference, boolean success) {
        this(orderId, providerReference, success, null, null);
    }
}

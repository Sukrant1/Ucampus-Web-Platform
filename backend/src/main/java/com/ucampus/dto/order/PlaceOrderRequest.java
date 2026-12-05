package com.ucampus.dto.order;

import com.ucampus.entity.enums.PaymentMethod;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public record PlaceOrderRequest(
        @NotBlank(message = "Pickup time slot is required")
        @Size(max = 60, message = "Pickup time slot must not exceed 60 characters")
        String pickupTimeSlot,

        @NotNull(message = "Payment method is required")
        PaymentMethod paymentMethod,

        @Size(max = 300, message = "Special instructions must not exceed 300 characters")
        String specialInstructions
) {
}

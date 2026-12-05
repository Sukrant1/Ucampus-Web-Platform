package com.ucampus.dto.order;

import jakarta.validation.constraints.Size;

public record CancelOrderRequest(
        @Size(max = 255, message = "Cancellation reason must not exceed 255 characters")
        String reason
) {
}

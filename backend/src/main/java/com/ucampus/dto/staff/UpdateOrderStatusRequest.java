package com.ucampus.dto.staff;

import com.ucampus.entity.enums.OrderStatus;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public record UpdateOrderStatusRequest(
        @NotNull(message = "Target status is required")
        OrderStatus status,

        @Size(max = 255, message = "Reason must not exceed 255 characters")
        String reason
) {
}

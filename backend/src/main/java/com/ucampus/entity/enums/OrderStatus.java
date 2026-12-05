package com.ucampus.entity.enums;

import java.util.EnumSet;
import java.util.Set;

/**
 * Order lifecycle states and their valid transitions.
 */
public enum OrderStatus {
    PLACED,
    ACCEPTED,
    PREPARING,
    READY_FOR_PICKUP,
    COMPLETED,
    CANCELLED,
    REJECTED;

    public Set<OrderStatus> allowedNextStatuses() {
        return switch (this) {
            case PLACED -> EnumSet.of(ACCEPTED, REJECTED, CANCELLED);
            case ACCEPTED -> EnumSet.of(PREPARING, CANCELLED);
            case PREPARING -> EnumSet.of(READY_FOR_PICKUP);
            case READY_FOR_PICKUP -> EnumSet.of(COMPLETED);
            case COMPLETED, CANCELLED, REJECTED -> EnumSet.noneOf(OrderStatus.class);
        };
    }

    public boolean canTransitionTo(OrderStatus next) {
        return next != null && allowedNextStatuses().contains(next);
    }
}

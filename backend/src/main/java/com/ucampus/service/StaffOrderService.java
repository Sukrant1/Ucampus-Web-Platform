package com.ucampus.service;

import com.ucampus.dto.order.OrderItemResponse;
import com.ucampus.dto.order.PaymentSummaryResponse;
import com.ucampus.dto.staff.StaffOrderResponse;
import com.ucampus.dto.staff.UpdateOrderStatusRequest;
import com.ucampus.entity.Canteen;
import com.ucampus.entity.MenuItem;
import com.ucampus.entity.Order;
import com.ucampus.entity.OrderItem;
import com.ucampus.entity.Payment;
import com.ucampus.entity.User;
import com.ucampus.entity.enums.OrderStatus;
import com.ucampus.entity.enums.PaymentMethod;
import com.ucampus.entity.enums.PaymentStatus;
import com.ucampus.exception.BadRequestException;
import com.ucampus.exception.ResourceNotFoundException;
import com.ucampus.repository.MenuItemRepository;
import com.ucampus.repository.OrderRepository;
import java.time.Instant;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class StaffOrderService {

    private static final List<OrderStatus> DEFAULT_QUEUE_STATUSES = List.of(
            OrderStatus.PLACED,
            OrderStatus.ACCEPTED,
            OrderStatus.PREPARING,
            OrderStatus.READY_FOR_PICKUP
    );

    private final OrderRepository orderRepository;
    private final MenuItemRepository menuItemRepository;
    private final CanteenService canteenService;

    public StaffOrderService(
            OrderRepository orderRepository,
            MenuItemRepository menuItemRepository,
            CanteenService canteenService) {
        this.orderRepository = orderRepository;
        this.menuItemRepository = menuItemRepository;
        this.canteenService = canteenService;
    }

    @Transactional(readOnly = true)
    public List<StaffOrderResponse> getOrderQueue(List<OrderStatus> statuses, Long outletId) {
        List<OrderStatus> targetStatuses = (statuses == null || statuses.isEmpty())
                ? DEFAULT_QUEUE_STATUSES
                : statuses;
        List<Order> orders = (outletId != null)
                ? orderRepository.findByCanteenIdAndStatusInOrderByCreatedAtAsc(outletId, targetStatuses)
                : orderRepository.findByStatusInOrderByCreatedAtAsc(targetStatuses);
        return orders.stream()
                .map(this::toStaffResponse)
                .toList();
    }

    @Transactional
    public StaffOrderResponse updateOrderStatus(Long orderId, UpdateOrderStatusRequest request) {
        Order order = orderRepository.findWithDetailsById(orderId)
                .orElseThrow(() -> new ResourceNotFoundException("Order not found"));

        OrderStatus next = request.status();
        if (next == OrderStatus.CANCELLED) {
            throw new BadRequestException("Staff cannot cancel orders; use REJECTED instead");
        }
        if (!order.getStatus().canTransitionTo(next)) {
            throw new BadRequestException(
                    "Invalid status transition from " + order.getStatus() + " to " + next);
        }

        if (next == OrderStatus.REJECTED) {
            if (request.reason() == null || request.reason().isBlank()) {
                throw new BadRequestException("Rejection reason is required");
            }
            order.setRejectionReason(request.reason().trim());
            restoreStock(order);
            if (order.getPayment() != null && order.getPayment().getPaymentStatus() == PaymentStatus.SUCCESS) {
                order.getPayment().setPaymentStatus(PaymentStatus.REFUNDED);
            }
        }

        if (next == OrderStatus.COMPLETED && order.getPayment() != null) {
            Payment payment = order.getPayment();
            if (payment.getPaymentMethod() == PaymentMethod.CASH_ON_PICKUP
                    && payment.getPaymentStatus() == PaymentStatus.PENDING) {
                payment.setPaymentStatus(PaymentStatus.SUCCESS);
                payment.setPaidAt(Instant.now());
            }
        }

        order.setStatus(next);
        Order saved = orderRepository.save(order);
        return toStaffResponse(saved);
    }

    private void restoreStock(Order order) {
        for (OrderItem item : order.getItems()) {
            MenuItem menuItem = item.getMenuItem();
            if (menuItem.getStockQuantity() != null) {
                menuItem.setStockQuantity(menuItem.getStockQuantity() + item.getQuantity());
                menuItemRepository.save(menuItem);
            }
        }
    }

    public StaffOrderResponse toStaffResponse(Order order) {
        User customer = order.getUser();
        List<OrderItemResponse> items = order.getItems().stream()
                .map(oi -> new OrderItemResponse(
                        oi.getId(),
                        oi.getMenuItem().getId(),
                        oi.getItemNameSnapshot(),
                        oi.getUnitPriceSnapshot(),
                        oi.getQuantity(),
                        oi.getLineTotal()))
                .toList();

        Payment payment = order.getPayment();
        PaymentSummaryResponse paymentSummary = payment == null ? null : new PaymentSummaryResponse(
                payment.getId(),
                payment.getPaymentMethod(),
                payment.getPaymentStatus(),
                payment.getAmount(),
                payment.getProviderReference(),
                payment.getPaidAt()
        );

        return new StaffOrderResponse(
                order.getId(),
                order.getOrderNumber(),
                order.getCanteen().getId(),
                order.getCanteen().getName(),
                order.getStatus(),
                customer.getFullName(),
                customer.getEmail(),
                customer.getPhone(),
                customer.getStudentId(),
                order.getTotalAmount(),
                order.getPickupTimeSlot(),
                order.getSpecialInstructions(),
                order.getRejectionReason(),
                order.getCreatedAt(),
                items,
                paymentSummary
        );
    }
}

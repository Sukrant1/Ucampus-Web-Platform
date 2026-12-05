package com.ucampus.service;

import com.ucampus.dto.payment.InitiatePaymentRequest;
import com.ucampus.dto.payment.PaymentResponse;
import com.ucampus.dto.payment.VerifyPaymentRequest;
import com.ucampus.entity.Order;
import com.ucampus.entity.Payment;
import com.ucampus.entity.enums.OrderStatus;
import com.ucampus.entity.enums.PaymentMethod;
import com.ucampus.entity.enums.PaymentStatus;
import com.ucampus.exception.BadRequestException;
import com.ucampus.exception.ForbiddenException;
import com.ucampus.exception.ResourceNotFoundException;
import com.ucampus.repository.OrderRepository;
import com.ucampus.repository.PaymentRepository;
import com.ucampus.service.payment.PaymentGateway;
import com.ucampus.service.payment.PaymentResult;
import com.ucampus.service.payment.RazorpayPaymentGateway;
import java.util.EnumMap;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class PaymentService {

    private final OrderRepository orderRepository;
    private final PaymentRepository paymentRepository;
    private final Map<PaymentMethod, PaymentGateway> gateways;

    public PaymentService(
            OrderRepository orderRepository,
            PaymentRepository paymentRepository,
            List<PaymentGateway> gatewayList) {
        this.orderRepository = orderRepository;
        this.paymentRepository = paymentRepository;
        this.gateways = new EnumMap<>(PaymentMethod.class);
        for (PaymentGateway gateway : gatewayList) {
            this.gateways.put(gateway.supportedMethod(), gateway);
        }
    }

    @Transactional
    public PaymentResponse initiatePayment(Long userId, InitiatePaymentRequest request) {
        Order order = loadOwnedActiveOrder(userId, request.orderId());
        Payment payment = order.getPayment();
        if (payment == null) {
            payment = new Payment();
            payment.setOrder(order);
            payment.setAmount(order.getTotalAmount());
        }

        if (payment.getPaymentStatus() == PaymentStatus.SUCCESS) {
            throw new BadRequestException("Order is already paid");
        }

        PaymentGateway gateway = resolveGateway(request.paymentMethod());
        PaymentResult result = gateway.initiate(order);

        payment.setPaymentMethod(request.paymentMethod());
        payment.setPaymentStatus(result.status());
        payment.setProviderReference(result.providerReference());
        payment.setPaidAt(result.paidAt());
        Payment saved = paymentRepository.save(payment);

        return toResponse(saved, order, result.message());
    }

    @Transactional
    public PaymentResponse verifyPayment(Long userId, VerifyPaymentRequest request) {
        Order order = loadOwnedActiveOrder(userId, request.orderId());
        Payment payment = order.getPayment();
        if (payment == null) {
            throw new BadRequestException("Payment has not been initiated for this order");
        }
        if (payment.getPaymentStatus() == PaymentStatus.SUCCESS) {
            throw new BadRequestException("Payment is already completed");
        }

        PaymentGateway gateway = resolveGateway(payment.getPaymentMethod());
        PaymentResult result;
        if (gateway instanceof RazorpayPaymentGateway rzp && rzp.isLiveConfigured()) {
            result = rzp.verifySignature(
                    request.providerReference().trim(),
                    request.razorpayPaymentId(),
                    request.razorpaySignature());
        } else {
            result = gateway.verify(order, request.providerReference().trim(), request.success());
        }

        payment.setPaymentStatus(result.status());
        payment.setProviderReference(result.providerReference());
        payment.setPaidAt(result.paidAt());
        Payment saved = paymentRepository.save(payment);

        return toResponse(saved, order, result.message());
    }

    private Order loadOwnedActiveOrder(Long userId, Long orderId) {
        Order order = orderRepository.findWithDetailsById(orderId)
                .orElseThrow(() -> new ResourceNotFoundException("Order not found"));
        if (!order.getUser().getId().equals(userId)) {
            throw new ForbiddenException("You do not have access to this order");
        }
        if (order.getStatus() == OrderStatus.CANCELLED
                || order.getStatus() == OrderStatus.REJECTED
                || order.getStatus() == OrderStatus.COMPLETED) {
            throw new BadRequestException("Payment is not allowed for order in status: " + order.getStatus());
        }
        return order;
    }

    private PaymentGateway resolveGateway(PaymentMethod method) {
        PaymentGateway gateway = gateways.get(method);
        if (gateway == null) {
            throw new BadRequestException("Unsupported payment method: " + method);
        }
        return gateway;
    }

    private PaymentResponse toResponse(Payment payment, Order order, String message) {
        String gatewayKey = null;
        if (payment.getPaymentMethod() == PaymentMethod.RAZORPAY
                && gateways.get(PaymentMethod.RAZORPAY) instanceof RazorpayPaymentGateway rzp) {
            gatewayKey = rzp.getKeyId();
        }
        return new PaymentResponse(
                payment.getId(),
                order.getId(),
                order.getOrderNumber(),
                payment.getPaymentMethod(),
                payment.getPaymentStatus(),
                payment.getAmount(),
                payment.getProviderReference(),
                payment.getPaidAt(),
                message,
                gatewayKey
        );
    }
}

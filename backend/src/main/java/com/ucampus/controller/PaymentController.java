package com.ucampus.controller;

import com.ucampus.dto.ApiResponse;
import com.ucampus.dto.payment.InitiatePaymentRequest;
import com.ucampus.dto.payment.PaymentResponse;
import com.ucampus.dto.payment.VerifyPaymentRequest;
import com.ucampus.security.CustomUserDetails;
import com.ucampus.service.PaymentService;
import jakarta.validation.Valid;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/payments")
public class PaymentController {

    private final PaymentService paymentService;

    public PaymentController(PaymentService paymentService) {
        this.paymentService = paymentService;
    }

    @PostMapping("/initiate")
    public ResponseEntity<ApiResponse<PaymentResponse>> initiatePayment(
            @AuthenticationPrincipal CustomUserDetails userDetails,
            @Valid @RequestBody InitiatePaymentRequest request) {
        PaymentResponse response = paymentService.initiatePayment(userDetails.getId(), request);
        return ResponseEntity.ok(ApiResponse.ok(response.message(), response));
    }

    @PostMapping("/verify")
    public ResponseEntity<ApiResponse<PaymentResponse>> verifyPayment(
            @AuthenticationPrincipal CustomUserDetails userDetails,
            @Valid @RequestBody VerifyPaymentRequest request) {
        PaymentResponse response = paymentService.verifyPayment(userDetails.getId(), request);
        return ResponseEntity.ok(ApiResponse.ok(response.message(), response));
    }
}

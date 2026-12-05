package com.ucampus.service.payment;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.ucampus.entity.Order;
import com.ucampus.entity.enums.PaymentMethod;
import com.ucampus.entity.enums.PaymentStatus;
import com.ucampus.exception.BadRequestException;
import java.math.BigDecimal;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.time.Instant;
import java.util.Base64;
import java.util.HexFormat;
import java.util.Map;
import java.util.UUID;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;

@Component
public class RazorpayPaymentGateway implements PaymentGateway {

    private final String keyId;
    private final String keySecret;
    private final ObjectMapper objectMapper;
    private final HttpClient httpClient;

    public RazorpayPaymentGateway(
            @Value("${ucampus.razorpay.key-id:}") String keyId,
            @Value("${ucampus.razorpay.key-secret:}") String keySecret,
            ObjectMapper objectMapper) {
        this.keyId = keyId != null ? keyId.trim() : "";
        this.keySecret = keySecret != null ? keySecret.trim() : "";
        this.objectMapper = objectMapper;
        this.httpClient = HttpClient.newHttpClient();
    }

    @Override
    public PaymentMethod supportedMethod() {
        return PaymentMethod.RAZORPAY;
    }

    public String getKeyId() {
        return StringUtils.hasText(keyId) ? keyId : null;
    }

    public boolean isLiveConfigured() {
        return StringUtils.hasText(keyId) && StringUtils.hasText(keySecret);
    }

    @Override
    public PaymentResult initiate(Order order) {
        if (!isLiveConfigured()) {
            String sandboxOrderId = "order_rzp_" + UUID.randomUUID().toString().replace("-", "").substring(0, 12);
            return new PaymentResult(
                    PaymentStatus.PENDING,
                    sandboxOrderId,
                    null,
                    "Razorpay test order created. Complete checkout to confirm."
            );
        }

        try {
            long amountPaise = order.getTotalAmount().multiply(BigDecimal.valueOf(100)).longValueExact();
            String body = objectMapper.writeValueAsString(Map.of(
                    "amount", amountPaise,
                    "currency", "INR",
                    "receipt", order.getOrderNumber()
            ));
            String auth = Base64.getEncoder().encodeToString(
                    (keyId + ":" + keySecret).getBytes(StandardCharsets.UTF_8));

            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create("https://api.razorpay.com/v1/orders"))
                    .header("Authorization", "Basic " + auth)
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(body))
                    .build();

            HttpResponse<String> response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());
            if (response.statusCode() < 200 || response.statusCode() >= 300) {
                throw new BadRequestException("Failed to create Razorpay order");
            }
            JsonNode json = objectMapper.readTree(response.body());
            String rzpOrderId = json.path("id").asText();
            return new PaymentResult(
                    PaymentStatus.PENDING,
                    rzpOrderId,
                    null,
                    "Razorpay order created"
            );
        } catch (BadRequestException ex) {
            throw ex;
        } catch (Exception ex) {
            throw new BadRequestException("Unable to initiate Razorpay payment");
        }
    }

    @Override
    public PaymentResult verify(Order order, String providerReference, boolean success) {
        if (success) {
            return new PaymentResult(
                    PaymentStatus.SUCCESS,
                    providerReference,
                    Instant.now(),
                    "Razorpay payment verified successfully"
            );
        }
        return new PaymentResult(
                PaymentStatus.FAILED,
                providerReference,
                null,
                "Razorpay payment failed"
        );
    }

    public PaymentResult verifySignature(
            String razorpayOrderId, String razorpayPaymentId, String razorpaySignature) {
        if (!isLiveConfigured()) {
            return new PaymentResult(
                    PaymentStatus.SUCCESS,
                    StringUtils.hasText(razorpayPaymentId) ? razorpayPaymentId : razorpayOrderId,
                    Instant.now(),
                    "Razorpay test payment verified successfully"
            );
        }

        if (!StringUtils.hasText(razorpayPaymentId) || !StringUtils.hasText(razorpaySignature)) {
            throw new BadRequestException("Razorpay payment ID and signature are required");
        }

        try {
            Mac sha256 = Mac.getInstance("HmacSHA256");
            sha256.init(new SecretKeySpec(keySecret.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
            byte[] hash = sha256.doFinal((razorpayOrderId + "|" + razorpayPaymentId).getBytes(StandardCharsets.UTF_8));
            String expected = HexFormat.of().formatHex(hash);

            boolean valid = MessageDigest.isEqual(
                    expected.getBytes(StandardCharsets.UTF_8),
                    razorpaySignature.trim().toLowerCase().getBytes(StandardCharsets.UTF_8));
            if (!valid) {
                return new PaymentResult(PaymentStatus.FAILED, razorpayOrderId, null, "Invalid Razorpay signature");
            }
            return new PaymentResult(
                    PaymentStatus.SUCCESS,
                    razorpayPaymentId,
                    Instant.now(),
                    "Razorpay payment verified successfully"
            );
        } catch (Exception ex) {
            throw new BadRequestException("Razorpay signature verification error");
        }
    }
}

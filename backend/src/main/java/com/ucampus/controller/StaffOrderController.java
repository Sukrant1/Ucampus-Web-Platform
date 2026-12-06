package com.ucampus.controller;

import com.ucampus.dto.ApiResponse;
import com.ucampus.dto.staff.StaffOrderResponse;
import com.ucampus.dto.staff.UpdateOrderStatusRequest;
import com.ucampus.entity.enums.OrderStatus;
import com.ucampus.service.StaffOrderService;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/staff/orders")
public class StaffOrderController {

    private final StaffOrderService staffOrderService;

    public StaffOrderController(StaffOrderService staffOrderService) {
        this.staffOrderService = staffOrderService;
    }

    @GetMapping
    public ResponseEntity<ApiResponse<List<StaffOrderResponse>>> getQueue(
            @RequestParam(required = false) List<OrderStatus> status,
            @RequestParam(required = false) Long outletId) {
        return ResponseEntity.ok(ApiResponse.ok(staffOrderService.getOrderQueue(status, outletId)));
    }

    @PatchMapping("/{id}/status")
    public ResponseEntity<ApiResponse<StaffOrderResponse>> updateStatus(
            @PathVariable Long id,
            @Valid @RequestBody UpdateOrderStatusRequest request) {
        StaffOrderResponse updated = staffOrderService.updateOrderStatus(id, request);
        return ResponseEntity.ok(ApiResponse.ok("Order status updated", updated));
    }
}

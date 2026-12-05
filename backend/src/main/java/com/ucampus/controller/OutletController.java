package com.ucampus.controller;

import com.ucampus.dto.ApiResponse;
import com.ucampus.dto.menu.OutletResponse;
import com.ucampus.service.CanteenService;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/outlets")
public class OutletController {

    private final CanteenService canteenService;

    public OutletController(CanteenService canteenService) {
        this.canteenService = canteenService;
    }

    @GetMapping
    public ResponseEntity<ApiResponse<List<OutletResponse>>> getOutlets() {
        return ResponseEntity.ok(ApiResponse.ok(canteenService.getAllActiveOutlets()));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<OutletResponse>> getOutlet(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(canteenService.getActiveOutlet(id)));
    }
}

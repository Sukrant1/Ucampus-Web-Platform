package com.ucampus.controller;

import com.ucampus.dto.ApiResponse;
import com.ucampus.dto.menu.CategoryResponse;
import com.ucampus.dto.menu.MenuHighlightsResponse;
import com.ucampus.dto.menu.MenuItemResponse;
import com.ucampus.service.MenuService;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1")
public class MenuController {

    private final MenuService menuService;

    public MenuController(MenuService menuService) {
        this.menuService = menuService;
    }

    @GetMapping("/categories")
    public ResponseEntity<ApiResponse<List<CategoryResponse>>> getCategories(
            @RequestParam(required = false) Long outletId) {
        return ResponseEntity.ok(ApiResponse.ok(menuService.getActiveCategories(outletId)));
    }

    @GetMapping("/menu")
    public ResponseEntity<ApiResponse<Page<MenuItemResponse>>> browseMenu(
            @RequestParam(required = false) Long outletId,
            @RequestParam(required = false) String search,
            @RequestParam(required = false) Long categoryId,
            @RequestParam(required = false) Boolean vegetarian,
            @RequestParam(defaultValue = "false") Boolean availableOnly,
            @RequestParam(defaultValue = "popular") String sort,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "12") int size) {
        return ResponseEntity.ok(ApiResponse.ok(
                menuService.browseMenu(outletId, search, categoryId, vegetarian, availableOnly, sort, page, size)));
    }

    @GetMapping("/menu/highlights")
    public ResponseEntity<ApiResponse<MenuHighlightsResponse>> getHighlights(
            @RequestParam(required = false) Long outletId) {
        return ResponseEntity.ok(ApiResponse.ok(menuService.getHighlights(outletId)));
    }

    @GetMapping("/menu/{id}")
    public ResponseEntity<ApiResponse<MenuItemResponse>> getMenuItem(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(menuService.getMenuItem(id)));
    }
}

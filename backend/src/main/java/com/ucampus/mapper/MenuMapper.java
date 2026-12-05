package com.ucampus.mapper;

import com.ucampus.dto.menu.CategoryResponse;
import com.ucampus.dto.menu.MenuItemResponse;
import com.ucampus.entity.Category;
import com.ucampus.entity.MenuItem;
import org.springframework.stereotype.Component;

@Component
public class MenuMapper {

    public CategoryResponse toCategoryResponse(Category category) {
        return new CategoryResponse(
                category.getId(),
                category.getName(),
                category.getDescription(),
                category.getDisplayOrder(),
                category.isActive()
        );
    }

    public MenuItemResponse toMenuItemResponse(MenuItem item) {
        return new MenuItemResponse(
                item.getId(),
                item.getCategory().getId(),
                item.getCategory().getName(),
                item.getName(),
                item.getDescription(),
                item.getPrice(),
                item.getImageUrl(),
                item.isVegetarian(),
                item.isAvailable(),
                item.isFeatured(),
                item.isSpecial(),
                item.getStockQuantity(),
                item.getOrderCount()
        );
    }
}

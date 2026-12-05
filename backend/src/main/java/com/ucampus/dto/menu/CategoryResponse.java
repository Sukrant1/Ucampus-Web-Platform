package com.ucampus.dto.menu;

public record CategoryResponse(
        Long id,
        String name,
        String description,
        int displayOrder,
        boolean active
) {
}

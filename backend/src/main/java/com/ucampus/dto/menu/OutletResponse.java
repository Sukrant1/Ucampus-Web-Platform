package com.ucampus.dto.menu;

import java.time.LocalTime;
import java.util.List;

public record OutletResponse(
        Long id,
        String code,
        String name,
        String location,
        LocalTime openingTime,
        LocalTime closingTime,
        long itemCount,
        List<MenuItemResponse> previewItems
) {
}

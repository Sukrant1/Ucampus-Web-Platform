package com.ucampus.dto.menu;

import java.util.List;

public record MenuHighlightsResponse(
        List<CategoryResponse> categories,
        List<MenuItemResponse> featured,
        List<MenuItemResponse> specials,
        List<MenuItemResponse> popular
) {
}

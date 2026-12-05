package com.ucampus.service;

import com.ucampus.dto.menu.CategoryResponse;
import com.ucampus.dto.menu.MenuHighlightsResponse;
import com.ucampus.dto.menu.MenuItemResponse;
import com.ucampus.entity.Canteen;
import com.ucampus.entity.MenuItem;
import com.ucampus.exception.ResourceNotFoundException;
import com.ucampus.mapper.MenuMapper;
import com.ucampus.repository.CategoryRepository;
import com.ucampus.repository.MenuItemRepository;
import jakarta.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

@Service
public class MenuService {

    private final MenuItemRepository menuItemRepository;
    private final CategoryRepository categoryRepository;
    private final CanteenService canteenService;
    private final MenuMapper menuMapper;

    public MenuService(
            MenuItemRepository menuItemRepository,
            CategoryRepository categoryRepository,
            CanteenService canteenService,
            MenuMapper menuMapper) {
        this.menuItemRepository = menuItemRepository;
        this.categoryRepository = categoryRepository;
        this.canteenService = canteenService;
        this.menuMapper = menuMapper;
    }

    @Transactional(readOnly = true)
    public List<CategoryResponse> getActiveCategories(Long outletId) {
        Canteen canteen = canteenService.resolveActiveCanteen(outletId);
        return categoryRepository.findByCanteenIdAndActiveTrueOrderByDisplayOrderAscNameAsc(canteen.getId())
                .stream()
                .map(menuMapper::toCategoryResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public Page<MenuItemResponse> browseMenu(
            Long outletId,
            String search,
            Long categoryId,
            Boolean vegetarian,
            Boolean availableOnly,
            String sortBy,
            int page,
            int size) {

        Canteen canteen = canteenService.resolveActiveCanteen(outletId);
        Sort sort = resolveSort(sortBy);
        Pageable pageable = PageRequest.of(Math.max(0, page), Math.min(Math.max(1, size), 50), sort);

        Specification<MenuItem> spec = (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();
            predicates.add(cb.equal(root.get("canteen").get("id"), canteen.getId()));
            predicates.add(cb.isTrue(root.get("category").get("active")));

            if (Boolean.TRUE.equals(availableOnly)) {
                predicates.add(cb.isTrue(root.get("available")));
            }
            if (categoryId != null) {
                predicates.add(cb.equal(root.get("category").get("id"), categoryId));
            }
            if (vegetarian != null) {
                predicates.add(cb.equal(root.get("vegetarian"), vegetarian));
            }
            if (StringUtils.hasText(search)) {
                String pattern = "%" + search.trim().toLowerCase() + "%";
                predicates.add(cb.or(
                        cb.like(cb.lower(root.get("name")), pattern),
                        cb.like(cb.lower(cb.coalesce(root.get("description"), "")), pattern)
                ));
            }
            return cb.and(predicates.toArray(new Predicate[0]));
        };

        return menuItemRepository.findAll(spec, pageable).map(menuMapper::toMenuItemResponse);
    }

    @Transactional(readOnly = true)
    public MenuItemResponse getMenuItem(Long id) {
        MenuItem item = menuItemRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Menu item not found"));
        return menuMapper.toMenuItemResponse(item);
    }

    @Transactional(readOnly = true)
    public MenuHighlightsResponse getHighlights(Long outletId) {
        Canteen canteen = canteenService.resolveActiveCanteen(outletId);
        Long canteenId = canteen.getId();

        List<CategoryResponse> categories = getActiveCategories(outletId);
        List<MenuItemResponse> featured = menuItemRepository
                .findTop6ByCanteenIdAndAvailableTrueAndFeaturedTrueOrderByOrderCountDesc(canteenId)
                .stream().map(menuMapper::toMenuItemResponse).toList();
        List<MenuItemResponse> specials = menuItemRepository
                .findTop6ByCanteenIdAndAvailableTrueAndSpecialTrueOrderByOrderCountDesc(canteenId)
                .stream().map(menuMapper::toMenuItemResponse).toList();
        List<MenuItemResponse> popular = menuItemRepository
                .findTop8ByCanteenIdAndAvailableTrueOrderByOrderCountDesc(canteenId)
                .stream().map(menuMapper::toMenuItemResponse).toList();

        return new MenuHighlightsResponse(categories, featured, specials, popular);
    }

    private Sort resolveSort(String sortBy) {
        if (sortBy == null) {
            return Sort.by(Sort.Direction.DESC, "orderCount");
        }
        return switch (sortBy) {
            case "price_asc" -> Sort.by(Sort.Direction.ASC, "price");
            case "price_desc" -> Sort.by(Sort.Direction.DESC, "price");
            case "name_asc" -> Sort.by(Sort.Direction.ASC, "name");
            default -> Sort.by(Sort.Direction.DESC, "orderCount");
        };
    }
}

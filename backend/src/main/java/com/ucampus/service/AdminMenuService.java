package com.ucampus.service;

import com.ucampus.dto.admin.CategoryRequest;
import com.ucampus.dto.admin.MenuItemRequest;
import com.ucampus.dto.menu.CategoryResponse;
import com.ucampus.dto.menu.MenuItemResponse;
import com.ucampus.entity.Canteen;
import com.ucampus.entity.Category;
import com.ucampus.entity.MenuItem;
import com.ucampus.exception.ConflictException;
import com.ucampus.exception.ResourceNotFoundException;
import com.ucampus.mapper.MenuMapper;
import com.ucampus.repository.CategoryRepository;
import com.ucampus.repository.MenuItemRepository;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AdminMenuService {

    private final CategoryRepository categoryRepository;
    private final MenuItemRepository menuItemRepository;
    private final CanteenService canteenService;
    private final MenuMapper menuMapper;

    public AdminMenuService(
            CategoryRepository categoryRepository,
            MenuItemRepository menuItemRepository,
            CanteenService canteenService,
            MenuMapper menuMapper) {
        this.categoryRepository = categoryRepository;
        this.menuItemRepository = menuItemRepository;
        this.canteenService = canteenService;
        this.menuMapper = menuMapper;
    }

    @Transactional(readOnly = true)
    public List<CategoryResponse> getAllCategories() {
        Canteen canteen = canteenService.getDefaultActiveCanteen();
        return categoryRepository.findByCanteenIdOrderByDisplayOrderAscNameAsc(canteen.getId())
                .stream()
                .map(menuMapper::toCategoryResponse)
                .toList();
    }

    @Transactional
    public CategoryResponse createCategory(CategoryRequest request) {
        Canteen canteen = canteenService.getDefaultActiveCanteen();
        String name = request.name().trim();
        if (categoryRepository.existsByCanteenIdAndNameIgnoreCase(canteen.getId(), name)) {
            throw new ConflictException("Category '" + name + "' already exists");
        }

        Category category = new Category();
        category.setCanteen(canteen);
        category.setName(name);
        category.setDescription(request.description() != null ? request.description().trim() : null);
        category.setDisplayOrder(request.displayOrder());
        category.setActive(request.active());

        return menuMapper.toCategoryResponse(categoryRepository.save(category));
    }

    @Transactional
    public CategoryResponse updateCategory(Long id, CategoryRequest request) {
        Category category = categoryRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Category not found"));

        String name = request.name().trim();
        if (!category.getName().equalsIgnoreCase(name)
                && categoryRepository.existsByCanteenIdAndNameIgnoreCase(category.getCanteen().getId(), name)) {
            throw new ConflictException("Category '" + name + "' already exists");
        }

        category.setName(name);
        category.setDescription(request.description() != null ? request.description().trim() : null);
        category.setDisplayOrder(request.displayOrder());
        category.setActive(request.active());

        return menuMapper.toCategoryResponse(categoryRepository.save(category));
    }

    @Transactional
    public void deleteCategory(Long id) {
        Category category = categoryRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Category not found"));
        if (menuItemRepository.existsByCategoryId(id)) {
            throw new ConflictException("Cannot delete category that still has menu items");
        }
        categoryRepository.delete(category);
    }

    @Transactional(readOnly = true)
    public Page<MenuItemResponse> getAllMenuItems(int page, int size) {
        int safePage = Math.max(page, 0);
        int safeSize = Math.min(Math.max(size, 1), 100);
        return menuItemRepository.findAll(
                PageRequest.of(safePage, safeSize, Sort.by(Sort.Direction.DESC, "id")))
                .map(menuMapper::toMenuItemResponse);
    }

    @Transactional
    public MenuItemResponse createMenuItem(MenuItemRequest request) {
        Canteen canteen = canteenService.getDefaultActiveCanteen();
        Category category = categoryRepository.findById(request.categoryId())
                .orElseThrow(() -> new ResourceNotFoundException("Category not found"));

        MenuItem item = new MenuItem();
        item.setCanteen(canteen);
        applyMenuItemFields(item, category, request);

        return menuMapper.toMenuItemResponse(menuItemRepository.save(item));
    }

    @Transactional
    public MenuItemResponse updateMenuItem(Long id, MenuItemRequest request) {
        MenuItem item = menuItemRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Menu item not found"));
        Category category = categoryRepository.findById(request.categoryId())
                .orElseThrow(() -> new ResourceNotFoundException("Category not found"));

        applyMenuItemFields(item, category, request);
        return menuMapper.toMenuItemResponse(menuItemRepository.save(item));
    }

    @Transactional
    public MenuItemResponse updateAvailability(Long id, boolean available) {
        MenuItem item = menuItemRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Menu item not found"));
        item.setAvailable(available);
        return menuMapper.toMenuItemResponse(menuItemRepository.save(item));
    }

    @Transactional
    public void deleteMenuItem(Long id) {
        MenuItem item = menuItemRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Menu item not found"));
        menuItemRepository.delete(item);
    }

    private void applyMenuItemFields(MenuItem item, Category category, MenuItemRequest request) {
        item.setCategory(category);
        item.setName(request.name().trim());
        item.setDescription(request.description() != null ? request.description().trim() : null);
        item.setPrice(request.price());
        item.setImageUrl(request.imageUrl() != null && !request.imageUrl().isBlank()
                ? request.imageUrl().trim() : null);
        item.setVegetarian(request.vegetarian());
        item.setAvailable(request.available());
        item.setFeatured(request.featured());
        item.setSpecial(request.special());
        item.setStockQuantity(request.stockQuantity());
    }
}

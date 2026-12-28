package com.ucampus.controller;

import static org.hamcrest.Matchers.hasSize;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.ucampus.entity.Canteen;
import com.ucampus.entity.Category;
import com.ucampus.entity.MenuItem;
import com.ucampus.repository.CanteenRepository;
import com.ucampus.repository.CategoryRepository;
import com.ucampus.repository.MenuItemRepository;
import java.math.BigDecimal;
import java.time.LocalTime;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

// Keep these destructive fixture resets isolated from order/cart controller tests.
@SpringBootTest(properties = "spring.datasource.url=jdbc:h2:mem:ucampus_menu_test;MODE=MySQL;DB_CLOSE_DELAY=-1")
@AutoConfigureMockMvc
@ActiveProfiles("test")
class MenuControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private CanteenRepository canteenRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @Autowired
    private MenuItemRepository menuItemRepository;

    private Category southIndian;
    private Category beverages;
    private MenuItem masalaDosa;

    @BeforeEach
    void setupData() {
        menuItemRepository.deleteAll();
        categoryRepository.deleteAll();
        canteenRepository.deleteAll();

        Canteen canteen = new Canteen();
        canteen.setName("Central Campus Canteen");
        canteen.setCode("MAIN_CANTEEN");
        canteen.setLocation("Ground Floor");
        canteen.setOpeningTime(LocalTime.of(8, 0));
        canteen.setClosingTime(LocalTime.of(21, 0));
        canteen.setActive(true);
        canteen = canteenRepository.save(canteen);

        southIndian = new Category();
        southIndian.setCanteen(canteen);
        southIndian.setName("South Indian");
        southIndian.setDisplayOrder(1);
        southIndian.setActive(true);
        southIndian = categoryRepository.save(southIndian);

        beverages = new Category();
        beverages.setCanteen(canteen);
        beverages.setName("Beverages");
        beverages.setDisplayOrder(2);
        beverages.setActive(true);
        beverages = categoryRepository.save(beverages);

        masalaDosa = createItem(canteen, southIndian, "Masala Dosa", "Crispy rice crepe", "65.00", true, true, true, 120);
        createItem(canteen, southIndian, "Chicken Dosa", "Spiced chicken filling", "110.00", false, true, false, 45);
        createItem(canteen, beverages, "Cold Coffee", "Chilled espresso blend", "55.00", true, true, true, 200);
        createItem(canteen, beverages, "Seasonal Mango Shake", "Out of season", "75.00", true, false, false, 10);
    }

    private MenuItem createItem(
            Canteen canteen, Category category, String name, String desc,
            String price, boolean veg, boolean available, boolean featured, int orderCount) {
        MenuItem item = new MenuItem();
        item.setCanteen(canteen);
        item.setCategory(category);
        item.setName(name);
        item.setDescription(desc);
        item.setPrice(new BigDecimal(price));
        item.setVegetarian(veg);
        item.setAvailable(available);
        item.setFeatured(featured);
        item.setSpecial(false);
        item.setOrderCount(orderCount);
        return menuItemRepository.save(item);
    }

    @Test
    void listCategoriesAndBrowseMenuWithFiltersSortingAndPagination() throws Exception {
        mockMvc.perform(get("/api/v1/categories"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data", hasSize(2)));

        // Available only + vegetarian + sorted by price ascending
        mockMvc.perform(get("/api/v1/menu")
                        .param("availableOnly", "true")
                        .param("vegetarian", "true")
                        .param("sort", "price_asc")
                        .param("page", "0")
                        .param("size", "10"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.content", hasSize(2)))
                .andExpect(jsonPath("$.data.content[0].name").value("Cold Coffee"))
                .andExpect(jsonPath("$.data.content[1].name").value("Masala Dosa"));

        // Search by keyword + category filter
        mockMvc.perform(get("/api/v1/menu")
                        .param("search", "dosa")
                        .param("categoryId", southIndian.getId().toString())
                        .param("sort", "popular"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.content", hasSize(2)))
                .andExpect(jsonPath("$.data.content[0].name").value("Masala Dosa"));

        // Single item details
        mockMvc.perform(get("/api/v1/menu/" + masalaDosa.getId()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.name").value("Masala Dosa"))
                .andExpect(jsonPath("$.data.price").value(65.0));

        // Non-existent item returns 404
        mockMvc.perform(get("/api/v1/menu/999999"))
                .andExpect(status().isNotFound());
    }

    @Test
    void highlightsReturnsFeaturedAndPopular() throws Exception {
        mockMvc.perform(get("/api/v1/menu/highlights"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.categories", hasSize(2)))
                .andExpect(jsonPath("$.data.featured", hasSize(2)))
                .andExpect(jsonPath("$.data.popular[0].name").value("Cold Coffee"));
    }
}

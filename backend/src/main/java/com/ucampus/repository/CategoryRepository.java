package com.ucampus.repository;

import com.ucampus.entity.Category;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoryRepository extends JpaRepository<Category, Long> {
    List<Category> findByCanteenIdAndActiveTrueOrderByDisplayOrderAscNameAsc(Long canteenId);
    List<Category> findByCanteenIdOrderByDisplayOrderAscNameAsc(Long canteenId);
    boolean existsByCanteenIdAndNameIgnoreCase(Long canteenId, String name);
}

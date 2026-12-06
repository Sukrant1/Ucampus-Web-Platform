package com.ucampus.repository;

import com.ucampus.entity.MenuItem;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;

public interface MenuItemRepository extends JpaRepository<MenuItem, Long>, JpaSpecificationExecutor<MenuItem> {
    boolean existsByCategoryId(Long categoryId);
    long countByCanteenIdAndAvailableTrue(Long canteenId);
    long countByAvailableTrue();
    List<MenuItem> findTop6ByCanteenIdAndAvailableTrueAndFeaturedTrueOrderByOrderCountDesc(Long canteenId);
    List<MenuItem> findTop6ByCanteenIdAndAvailableTrueAndSpecialTrueOrderByOrderCountDesc(Long canteenId);
    List<MenuItem> findTop8ByCanteenIdAndAvailableTrueOrderByOrderCountDesc(Long canteenId);
}

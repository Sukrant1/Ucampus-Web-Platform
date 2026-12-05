package com.ucampus.repository;

import com.ucampus.entity.Review;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ReviewRepository extends JpaRepository<Review, Long> {
    List<Review> findByMenuItemIdOrderByCreatedAtDesc(Long menuItemId);
}

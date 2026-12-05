package com.ucampus.repository;

import com.ucampus.entity.Canteen;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CanteenRepository extends JpaRepository<Canteen, Long> {
    Optional<Canteen> findByCodeAndActiveTrue(String code);
    Optional<Canteen> findByCode(String code);
    Optional<Canteen> findByIdAndActiveTrue(Long id);
    Optional<Canteen> findFirstByActiveTrueOrderByIdAsc();
    List<Canteen> findByActiveTrueOrderByIdAsc();
}

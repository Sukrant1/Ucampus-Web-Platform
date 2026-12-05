package com.ucampus.repository;

import com.ucampus.entity.User;
import com.ucampus.entity.enums.RoleName;
import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByEmailIgnoreCase(String email);
    boolean existsByEmailIgnoreCase(String email);
    boolean existsByStudentIdIgnoreCase(String studentId);

    @Query("""
            SELECT COUNT(DISTINCT u) FROM User u
            JOIN u.roles r
            WHERE r.name = :roleName
            """)
    long countByRoleName(@Param("roleName") RoleName roleName);

    @Query("""
            SELECT DISTINCT u FROM User u
            JOIN u.roles r
            WHERE (:roleName IS NULL OR r.name = :roleName)
              AND (:search IS NULL OR LOWER(u.fullName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(u.email) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(COALESCE(u.studentId, '')) LIKE LOWER(CONCAT('%', :search, '%')))
            """)
    Page<User> searchUsers(@Param("roleName") RoleName roleName,
                           @Param("search") String search,
                           Pageable pageable);
}

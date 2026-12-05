package com.ucampus.config;

import com.ucampus.entity.Canteen;
import com.ucampus.entity.Role;
import com.ucampus.entity.User;
import com.ucampus.entity.enums.RoleName;
import com.ucampus.repository.CanteenRepository;
import com.ucampus.repository.RoleRepository;
import com.ucampus.repository.UserRepository;
import java.util.Set;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Profile;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

/**
 * Seeds default Admin and Staff accounts in local dev profile if not already present.
 */
@Component
@Profile("dev")
public class DevDataInitializer implements CommandLineRunner {

    private static final Logger log = LoggerFactory.getLogger(DevDataInitializer.class);

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final CanteenRepository canteenRepository;
    private final PasswordEncoder passwordEncoder;
    private final String defaultCanteenCode;
    private final String adminPassword;
    private final String staffPassword;

    public DevDataInitializer(
            UserRepository userRepository,
            RoleRepository roleRepository,
            CanteenRepository canteenRepository,
            PasswordEncoder passwordEncoder,
            @Value("${ucampus.business.default-canteen-code}") String defaultCanteenCode,
            @Value("${UCAMPUS_DEV_ADMIN_PASSWORD:Admin@123}") String adminPassword,
            @Value("${UCAMPUS_DEV_STAFF_PASSWORD:Staff@123}") String staffPassword) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.canteenRepository = canteenRepository;
        this.passwordEncoder = passwordEncoder;
        this.defaultCanteenCode = defaultCanteenCode;
        this.adminPassword = adminPassword;
        this.staffPassword = staffPassword;
    }

    @Override
    @Transactional
    public void run(String... args) {
        Canteen canteen = canteenRepository.findByCode(defaultCanteenCode).orElse(null);
        if (canteen == null) {
            return;
        }

        seedUserIfMissing("admin@ucampus.edu", "Campus Canteen Admin", "9999000001",
                adminPassword, RoleName.ROLE_ADMIN, canteen);
        seedUserIfMissing("staff@ucampus.edu", "Kitchen Staff Lead", "9999000002",
                staffPassword, RoleName.ROLE_STAFF, canteen);
    }

    private void seedUserIfMissing(
            String email, String fullName, String phone,
            String rawPassword, RoleName roleName, Canteen canteen) {
        if (userRepository.existsByEmailIgnoreCase(email)) {
            return;
        }
        Role role = roleRepository.findByName(roleName).orElse(null);
        if (role == null) {
            return;
        }
        User user = new User();
        user.setEmail(email);
        user.setFullName(fullName);
        user.setPhone(phone);
        user.setPasswordHash(passwordEncoder.encode(rawPassword));
        user.setActive(true);
        user.setCanteen(canteen);
        user.setRoles(Set.of(role));
        userRepository.save(user);
        log.info("Seeded dev account: {} ({})", email, roleName);
    }
}

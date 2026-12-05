package com.ucampus.service;

import com.ucampus.dto.menu.MenuItemResponse;
import com.ucampus.dto.menu.OutletResponse;
import com.ucampus.entity.Canteen;
import com.ucampus.exception.ResourceNotFoundException;
import com.ucampus.mapper.MenuMapper;
import com.ucampus.repository.CanteenRepository;
import com.ucampus.repository.MenuItemRepository;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class CanteenService {

    private final CanteenRepository canteenRepository;
    private final MenuItemRepository menuItemRepository;
    private final MenuMapper menuMapper;
    private final String defaultCanteenCode;

    public CanteenService(
            CanteenRepository canteenRepository,
            MenuItemRepository menuItemRepository,
            MenuMapper menuMapper,
            @Value("${ucampus.business.default-canteen-code}") String defaultCanteenCode) {
        this.canteenRepository = canteenRepository;
        this.menuItemRepository = menuItemRepository;
        this.menuMapper = menuMapper;
        this.defaultCanteenCode = defaultCanteenCode;
    }

    @Transactional(readOnly = true)
    public Canteen getDefaultActiveCanteen() {
        return canteenRepository.findByCodeAndActiveTrue(defaultCanteenCode)
                .or(() -> canteenRepository.findFirstByActiveTrueOrderByIdAsc())
                .orElseThrow(() -> new ResourceNotFoundException("Active canteen not found"));
    }

    @Transactional(readOnly = true)
    public Canteen resolveActiveCanteen(Long outletId) {
        if (outletId == null) {
            return getDefaultActiveCanteen();
        }
        return canteenRepository.findByIdAndActiveTrue(outletId)
                .orElseThrow(() -> new ResourceNotFoundException("Active outlet not found"));
    }

    private static final Map<String, Integer> OUTLET_ORDER = Map.of(
            "BURGER_KING", 1,
            "STARBUCKS", 2,
            "DOMINOS", 3,
            "KFC", 4
    );

    @Transactional(readOnly = true)
    public List<OutletResponse> getAllActiveOutlets() {
        return canteenRepository.findByActiveTrueOrderByIdAsc().stream()
                .sorted(Comparator.comparingInt(c -> OUTLET_ORDER.getOrDefault(c.getCode(), 99)))
                .map(this::toOutletResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public OutletResponse getActiveOutlet(Long id) {
        return toOutletResponse(resolveActiveCanteen(id));
    }

    private OutletResponse toOutletResponse(Canteen canteen) {
        long itemCount = menuItemRepository.countByCanteenIdAndAvailableTrue(canteen.getId());
        List<MenuItemResponse> previewItems = menuItemRepository
                .findTop8ByCanteenIdAndAvailableTrueOrderByOrderCountDesc(canteen.getId())
                .stream()
                .limit(3)
                .map(menuMapper::toMenuItemResponse)
                .toList();
        return new OutletResponse(
                canteen.getId(),
                canteen.getCode(),
                canteen.getName(),
                canteen.getLocation(),
                canteen.getOpeningTime(),
                canteen.getClosingTime(),
                itemCount,
                previewItems
        );
    }
}

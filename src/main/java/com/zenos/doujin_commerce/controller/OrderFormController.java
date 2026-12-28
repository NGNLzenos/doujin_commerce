package com.zenos.doujin_commerce.controller;

import com.zenos.doujin_commerce.dto.CreateOrderRequest;
import com.zenos.doujin_commerce.entity.Location;
import com.zenos.doujin_commerce.entity.ProductVariant;
import com.zenos.doujin_commerce.entity.SalesOrder;
import com.zenos.doujin_commerce.repository.InventoryTransactionRepository;
import com.zenos.doujin_commerce.repository.LocationRepository;
import com.zenos.doujin_commerce.repository.ProductVariantRepository;
import com.zenos.doujin_commerce.repository.SalesChannelRepository;
import com.zenos.doujin_commerce.service.OrderPlacementService;
import jakarta.validation.ConstraintViolation;
import jakarta.validation.Validator;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Controller
public class OrderFormController {

    private final OrderPlacementService placementService;
    private final SalesChannelRepository channelRepository;
    private final LocationRepository locationRepository;
    private final ProductVariantRepository variantRepository;
    private final InventoryTransactionRepository transactionRepository;
    private final Validator validator;

    public OrderFormController(OrderPlacementService placementService,
                               SalesChannelRepository channelRepository,
                               LocationRepository locationRepository,
                               ProductVariantRepository variantRepository,
                               InventoryTransactionRepository transactionRepository,
                               Validator validator) {
        this.placementService = placementService;
        this.channelRepository = channelRepository;
        this.locationRepository = locationRepository;
        this.variantRepository = variantRepository;
        this.transactionRepository = transactionRepository;
        this.validator = validator;
    }

    @PreAuthorize("hasAuthority('ORDER_CREATE')")
    @GetMapping("/orders/new")
    public String form(Model model) {
        model.addAttribute("channels", channelRepository.findAll());
        model.addAttribute("locations", locationRepository.findAll());
        model.addAttribute("variants", variantRepository.findAll());
        return "order-new";
    }

    @PreAuthorize("hasAuthority('ORDER_CREATE')")
    @PostMapping("/orders/new")
    public String submit(@RequestParam(required = false) Long channelId,
                         @RequestParam(required = false) Long locationId,
                         @RequestParam List<Long> variantId,
                         @RequestParam List<Integer> quantity,
                         RedirectAttributes redirect) {

        List<CreateOrderRequest.Item> items = new ArrayList<>();
        for (int i = 0; i < variantId.size(); i++) {
            Long id = variantId.get(i);
            Integer qty = i < quantity.size() ? quantity.get(i) : null;
            if (id == null && qty == null) {
                continue;
            }
            items.add(new CreateOrderRequest.Item(id, qty));
        }

        CreateOrderRequest request =
                new CreateOrderRequest(channelId, locationId, null, items);

        Set<ConstraintViolation<CreateOrderRequest>> violations = validator.validate(request);
        if (!violations.isEmpty()) {
            String message = violations.stream()
                    .map(ConstraintViolation::getMessage)
                    .collect(Collectors.joining("、"));
            redirect.addFlashAttribute("error", message);
            return "redirect:/orders/new";
        }

        try {
            SalesOrder order = placementService.place(request);
            redirect.addFlashAttribute("success", "下單成功：" + order.getOrderNumber());
        } catch (ResponseStatusException e) {
            redirect.addFlashAttribute("error", e.getReason());
        }
        return "redirect:/orders/new";
    }

    @PreAuthorize("hasAuthority('INVENTORY_VIEW')")
    @GetMapping("/transactions")
    public String transactions(Model model) {
        model.addAttribute("transactions",
                transactionRepository.findAllByOrderByTransactionIdDesc());
        model.addAttribute("skuMap", variantRepository.findAll().stream()
                .collect(Collectors.toMap(ProductVariant::getVariantId, ProductVariant::getSku)));
        model.addAttribute("locationMap", locationRepository.findAll().stream()
                .collect(Collectors.toMap(Location::getLocationId, Location::getLocationName)));
        return "transactions";
    }
}
package org.exam.rentspace.controller;

import org.exam.rentspace.model.*;
import org.exam.rentspace.repository.*;
import org.exam.rentspace.service.FlatService;
import org.exam.rentspace.service.OrderService;
import org.exam.rentspace.service.UserService;
import org.springframework.data.domain.Sort;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import org.springframework.security.core.annotation.AuthenticationPrincipal;

import java.util.HashMap;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import static java.util.stream.Collectors.toList;

import java.security.Principal;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.RequestMapping;

@RequestMapping("/flats")
@Controller
public class FlatController {
    private final UserService userService;
    private final RegionRepository regionsRepository;
    private final FlatService flatService;
    public final OrderService orderService;
    private static final Logger logger = LoggerFactory.getLogger(FlatController.class);
    private final FlatRepository flatRepository;

    public FlatController(UserService userService, RegionRepository regionsRepository, FlatService flatService, OrderService orderService, FlatRepository flatRepository) {
        this.userService = userService;
        this.regionsRepository = regionsRepository;
        this.flatService = flatService;
        this.orderService = orderService;
        this.flatRepository = flatRepository;
    }
    @ModelAttribute
    public void addCommonAttributes(Model model, Principal principal) {
        model.addAttribute("navbar", "fragments/navbar");
        if (principal != null) {
            model.addAttribute("username", principal.getName());
        }
    }
    @GetMapping("/addFlat")
    public String addFlat(@AuthenticationPrincipal org.springframework.security.core.userdetails.User currentUser, Model model) {
        List<Region> regions = userService.findAllRegions();
        List<Category> categories = flatService.findAllCategories();
        model.addAttribute("regions", regions);
        model.addAttribute("categories", categories);
        return "addFlat";
    }

    @PostMapping("/addFlat")
    public String addFlatForm(
            @AuthenticationPrincipal org.springframework.security.core.userdetails.User currentUser,
            @RequestParam("regionId") Integer regionId,
            @RequestParam("cityId") Integer cityId,
            @RequestParam("categoryId") Integer categoryId,
            @RequestParam("price") Double price,
            @RequestParam("name") String name,
            @RequestParam("description") String description,
            @RequestParam("roomsCount") Integer roomsCount) {

        User user = flatService.findByUsername(currentUser.getUsername());
        flatService.addFlat(user, regionId, cityId, categoryId, price, name, description, roomsCount);
        return "redirect:/flats/sale";
    }

    @GetMapping("/sale")
    public String sale(@AuthenticationPrincipal org.springframework.security.core.userdetails.User currentUser, Model model) {
        User user = flatService.findByUsername(currentUser.getUsername());
        List<Flat> flats1 = flatRepository.findByOwnerIdAndStatus_Id(user.getId(), 1); // Активний
        List<Flat> flats2 = flatRepository.findByOwnerIdAndStatus_Id(user.getId(), 2); // Архів

        List<Ordering> orders3 = orderService.findAllOrdersByOwnerAndStatus(user, 3)
                .stream()
                .filter(order -> order.getMonthCount() > 0)
                .toList();

        List<Ordering> orders4 = orderService.findAllOrdersByOwnerAndStatus(user, 5)
                .stream()
                .filter(order -> order.getMonthCount() == 0)
                .toList();

        List<Flat> flats3 = orders3.stream()
                .map(Ordering::getFlat)
                .toList();
        List<Flat> flats4 = orders4.stream()
                .map(Ordering::getFlat)
                .toList();
        Map<Ordering, Flat> orderFlatMap1 = new HashMap<>();
        Map<Ordering, Flat> orderFlatMap2 = new HashMap<>();
        for (int i = 0; i < orders3.size(); i++) {
            orderFlatMap1.put(orders3.get(i), flats3.get(i));
        }
        for (int i = 0; i < orders4.size(); i++) {
            orderFlatMap2.put(orders4.get(i), flats4.get(i));
        }

        model.addAttribute("flats1", flats1);
        model.addAttribute("flats2", flats2);
        model.addAttribute("orderFlatMap1", orderFlatMap1);
        model.addAttribute("orderFlatMap2", orderFlatMap2);
        model.addAttribute("size1", flats3.size());
        model.addAttribute("size2", flats4.size());
        model.addAttribute("size3", orders3.size());
        model.addAttribute("size4", orders4.size());
        return "sale";
    }
    @GetMapping("/rent")
    public String rent(@AuthenticationPrincipal org.springframework.security.core.userdetails.User currentUser, Model model) {
        User user = flatService.findByUsername(currentUser.getUsername());
        List<Ordering> orders1 = orderService.findAllOrdersByUserAndStatus(user, "Здається");
        List<Flat> flats1 = orders1.stream()
                .map(Ordering::getFlat)
                .toList();
        List<Ordering> orders2 = orderService.findAllOrdersByUserAndStatus(user, "Відгук Клієнта");
        List<Flat> flats2 = orders2.stream()
                .map(Ordering::getFlat)
                .toList();
        Map<Ordering, Flat> orderFlatMap1 = new HashMap<>();
        Map<Ordering, Flat> orderFlatMap2 = new HashMap<>();
        for (int i = 0; i < orders1.size(); i++) {
            orderFlatMap1.put(orders1.get(i), flats1.get(i));
        }
        for (int i = 0; i < orders2.size(); i++) {
            orderFlatMap2.put(orders2.get(i), flats2.get(i));
        }
        logger.info("orderFlatMap1: {}", orderFlatMap1);
        logger.info("orderFlatMap2: {}", orderFlatMap2);
        model.addAttribute("orderFlatMap1", orderFlatMap1);
        model.addAttribute("orderFlatMap2", orderFlatMap2);
        return "rent";
    }
    @GetMapping("/editFlat")
    public String editFlat(@RequestParam("flatId") Integer flatId, Model model) {
        Optional<Flat> flatOptional = flatService.getFlatById(flatId);
        List<Status> statuses = flatService.findAllStatuses();
        List<Status> firstTwoStatuses = statuses.size() >= 2 ? statuses.subList(0, 2) : statuses;
        if (flatOptional.isPresent()) {
            model.addAttribute("flat", flatOptional.get());
            model.addAttribute("regions", flatService.findAllRegions());
            model.addAttribute("categories", flatService.findAllCategories());
            model.addAttribute("statuses", firstTwoStatuses); // Додаємо статуси
            return "editFlat";
        }
        return "redirect:/flats/sale";
    }

    @PostMapping("/editFlat")
    public String updateFlat(@RequestParam("flatId") Integer flatId,
                             @RequestParam("regionId") Integer regionId,
                             @RequestParam("cityId") Integer cityId,
                             @RequestParam("categoryId") Integer categoryId,
                             @RequestParam("statusId") Integer statusId, // Додаємо статус
                             @RequestParam("price") Double price,
                             @RequestParam("name") String name,
                             @RequestParam("description") String description,
                             @RequestParam("roomsCount") Integer roomsCount) {
        flatService.updateFlat(flatId, regionId, cityId, categoryId, statusId, price, name, description, roomsCount);
        return "redirect:/flats/sale";
    }

    @PostMapping("/generateFlat")
    public String generateFlat(@AuthenticationPrincipal org.springframework.security.core.userdetails.User currentUser) {
        flatService.generateFlat(userService.findByUsername(currentUser.getUsername()));
        return "redirect:/flats/sale";
    }
    @PostMapping("/deleteFlat")
    public String deleteFlat(@RequestParam("flatId") Integer flatId) {
        flatService.deleteFlatById(flatId);
        return "redirect:/flats/sale";
    }
}

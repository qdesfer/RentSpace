package org.exam.rentspace.controller;
import org.exam.rentspace.model.*;
import org.exam.rentspace.repository.*;
import org.exam.rentspace.service.FlatService;
import org.exam.rentspace.service.OrderService;
import org.exam.rentspace.service.UserService;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import org.springframework.security.core.annotation.AuthenticationPrincipal;

import java.security.Principal;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import org.springframework.web.bind.annotation.RequestMapping;
@RequestMapping("/order")
@Controller
public class OrderController {

    private final FlatService flatService;
    private final OrderRepository orderRepository;
    private final UserRepository userRepository;
    private final CityRepository cityRepository;
    private final RegionRepository regionRepository;
    private final OrderService orderService;
    private final FlatRepository flatRepository;
    private final ReviewRepository reviewRepository;

    public OrderController(FlatService flatService, OrderRepository orderRepository, UserRepository userRepository, CityRepository cityRepository, RegionRepository regionRepository, OrderService orderService, FlatRepository flatRepository, ReviewRepository reviewRepository) {
        this.flatService = flatService;
        this.orderRepository = orderRepository;
        this.userRepository = userRepository;
        this.cityRepository = cityRepository;
        this.regionRepository = regionRepository;
        this.orderService = orderService;
        this.flatRepository = flatRepository;
        this.reviewRepository = reviewRepository;
    }
    @ModelAttribute
    public void addCommonAttributes(Model model, Principal principal) {
        model.addAttribute("navbar", "fragments/navbar");
        if (principal != null) {
            model.addAttribute("username", principal.getName());
        }
    }
    @GetMapping
    public String order(@AuthenticationPrincipal org.springframework.security.core.userdetails.User currentUser, Model model, @RequestParam("flatId") Integer flatId) {
       Flat flat = flatService.getFlatById(flatId).orElse(null);
       User user = flatService.findByUsername(currentUser.getUsername());
       model.addAttribute("flat", flat);
       model.addAttribute("user", user);
       return "order";
    }
    @PostMapping("/addOrder")
    public String addOrder(@RequestParam("flatId") Integer flatId,
                           @RequestParam("userId") Integer userId,
                           @RequestParam("startDate") String startDate,
                           @RequestParam("monthCount") Integer monthCount) {
        orderService.addOrder(flatId, userId, startDate, monthCount);
        return "redirect:/flats/rent";
    }
    @GetMapping("/review")
    public String setReview(@RequestParam("orderId") Integer orderId,
                         @RequestParam("fromId") Integer fromId,
                         @RequestParam("toId") Integer toId,
                            @RequestParam("statusName") String statusName,
                            Model model) {
        model.addAttribute("orderId", orderId);
        model.addAttribute("fromId", fromId);
        model.addAttribute("toId", toId);
        model.addAttribute("statusName", statusName);
        return "review";
    }
    @PostMapping("/addReview")
    public String addReview(@RequestParam("orderId") Integer orderId,
                         @RequestParam("fromId") Integer fromId,
                         @RequestParam("toId") Integer toId,
                         @RequestParam("rating") Integer rating,
                         @RequestParam("comment") String comment,
                         @RequestParam("statusName") String statusName) {
        orderService.addReview(orderId, fromId, toId, rating, comment, statusName);
        orderService.avgRatingUser(toId);
        if (Objects.equals(statusName, "Відгук Клієнта")) {
            orderService.avgRatingFlat(orderId);
        }

        return "redirect:/flats/rent";
    }
    @GetMapping("/test")
    public String test(Model model) {
        List<Review> reviews1 = reviewRepository.findByOrder_Id(3);
        List<Review> reviews2 = reviewRepository.findByOrder(orderRepository.findById(3).orElse(null));
        model.addAttribute("size1", reviews1.size());
        model.addAttribute("size2", reviews2.size());
        return "test";
    }
}



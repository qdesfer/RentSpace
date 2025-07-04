package org.exam.rentspace.controller;

import org.exam.rentspace.model.User;
import org.exam.rentspace.service.UserService;
import org.exam.rentspace.model.City;
import org.exam.rentspace.model.Region;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.exam.rentspace.repository.RegionRepository;

import org.springframework.security.core.annotation.AuthenticationPrincipal;

import java.security.Principal;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Controller
public class UserController {

    private final UserService userService;
    private final RegionRepository regionsRepository;
    private static final Logger logger = LoggerFactory.getLogger(UserController.class);

    public UserController(UserService userService, RegionRepository regionsRepository) {
        this.userService = userService;
        this.regionsRepository = regionsRepository;
    }
    @ModelAttribute
    public void addCommonAttributes(Model model, Principal principal) {
        model.addAttribute("navbar", "fragments/navbar");
        if (principal != null) {
            model.addAttribute("username", principal.getName());
        }
    }
    // Форма реєстрації
    @GetMapping("/register")
    public String showRegistrationForm(Model model) {
        model.addAttribute("user", new User());
        List<Region> regions = userService.findAllRegions();
        model.addAttribute("regions", regions);
        return "register";
    }
    @GetMapping("/region")
    public String getRegions(Model model) {
        List<Region> regions = regionsRepository.findAll();
        model.addAttribute("regions", regions);
        List<City> cities = userService.findCitiesByRegion(1);
        model.addAttribute("cities", cities);
        return "regions";
    }

    @PostMapping("/register")
    public String registerUser(@ModelAttribute User user,
                               @RequestParam("regionId") Integer regionId,
                               @RequestParam("cityId") Integer cityId) {
        try {
            userService.registerUser(user, regionId, cityId);
            return "redirect:/login";
        } catch (Exception e) {
            return "redirect:/register?error=true";
        }
    }

    @GetMapping("/login")
    public String showLoginForm() {
        return "login";
    }

    @GetMapping("/profile")
    public String getProfile(@AuthenticationPrincipal org.springframework.security.core.userdetails.User currentUser, Model model) {

        User user = userService.findByUsername(currentUser.getUsername());

        if (user != null) {
            model.addAttribute("username", user.getLogin());
            model.addAttribute("fio", user.getFio());
            model.addAttribute("email", user.getEmail());
            model.addAttribute("rating", user.getUserRating());
        } else {
            return "redirect:/login";
        }

        return "profile";
    }

    // Сторінка для заблокованих користувачів
    @GetMapping("/block")
    public String getBlockedPage(@AuthenticationPrincipal org.springframework.security.core.userdetails.User currentUser, Model model) {
       User user = userService.findByUsername(currentUser.getUsername());

        if (user != null) {
            model.addAttribute("username", user.getLogin());
            model.addAttribute("message", "Ваш обліковий запис було заблоковано.");
            model.addAttribute("contactEmail", "support@example.com");
        }
        else {
            return "redirect:/login";
        }
        return "blocked";
    }

    @GetMapping("/cities/{regionId}")
    @ResponseBody
    public List<City> getCitiesByRegion(@PathVariable Integer regionId) {
        return (regionId == 0) ? userService.findAllCities() : userService.findCitiesByRegion(regionId);

    }


}

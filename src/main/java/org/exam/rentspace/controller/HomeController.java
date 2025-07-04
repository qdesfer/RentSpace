package org.exam.rentspace.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.security.Principal;

@Controller
public class HomeController {

    @GetMapping("/")
    public String home() {
        return "index";
    }
    @ModelAttribute
    public void addCommonAttributes(Model model, Principal principal) {
        model.addAttribute("navbar", "fragments/navbar");
        if (principal != null) {
            model.addAttribute("username", principal.getName());
        }
    }

}
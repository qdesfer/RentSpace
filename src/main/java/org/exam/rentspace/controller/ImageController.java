package org.exam.rentspace.controller;

import jakarta.servlet.http.HttpSession;
import org.exam.rentspace.model.Region;
import org.exam.rentspace.model.Category;
import org.exam.rentspace.model.User;
import org.exam.rentspace.service.FileStorageService;
import org.exam.rentspace.service.FlatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.exam.rentspace.model.Flat;
import org.exam.rentspace.repository.FlatRepository;
import java.io.IOException;
import java.security.Principal;
import java.util.*;


import org.springframework.web.bind.annotation.*;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.stream.Collectors;

@RequestMapping("/flats")
@Controller
public class ImageController {

    private final FileStorageService fileStorageService;
    private final FlatRepository flatRepository;
    private final FlatService flatService;

    @Autowired
    public ImageController(FileStorageService fileStorageService,
                           FlatRepository flatRepository, FlatService flatService) {
        this.fileStorageService = fileStorageService;
        this.flatRepository = flatRepository;
        this.flatService = flatService;
    }

    @PostMapping("/upload")
    public String handleUploadForm(@RequestParam("flatId") Integer flatId, HttpSession session, Model model) {
        session.setAttribute("flatId", flatId);

        List<String> currentImages = fileStorageService.getImagesById(flatId);
        model.addAttribute("currentImages", currentImages);

        return "imageUpload";
    }

    @ModelAttribute
    public void addCommonAttributes(Model model, Principal principal) {
        model.addAttribute("navbar", "fragments/navbar");
        if (principal != null) {
            model.addAttribute("username", principal.getName());
        }
    }

    @PostMapping("/upload-ajax")
    public ResponseEntity<?> uploadImageAjax(@RequestParam("file") MultipartFile file, HttpSession session) {
        Integer flatId = (Integer) session.getAttribute("flatId");
        if (flatId == null) {
            return ResponseEntity.badRequest().body("Не вибрано квартиру");
        }

        try {
            if (file.isEmpty()) {
                return ResponseEntity.badRequest().body("Файл не вибрано");
            }

            String savedFileName = fileStorageService.saveFile(file, flatId);
            Map<String, String> response = new HashMap<>();
            response.put("fileName", savedFileName);
            response.put("originalName", file.getOriginalFilename());

            return ResponseEntity.ok(response);
        } catch (IOException e) {
            return ResponseEntity.internalServerError().body("Помилка завантаження файлу");
        }
    }


    @DeleteMapping("/delete-image")
    public ResponseEntity<?> deleteImage(@RequestParam("fileName") String fileName, @RequestParam("flatId") Integer flatId) {
        try {
            Path imagePath = Paths.get(System.getProperty("user.dir"), "uploads", fileName);
            if (Files.exists(imagePath)) {
                Files.delete(imagePath);
                fileStorageService.deleteFile(fileName);
                List<String> currentImages = fileStorageService.getImagesById(flatId);
                return ResponseEntity.ok("Зображення видалено успішно");
            } else {
                return ResponseEntity.badRequest().body("Файл не знайдено");
            }
        } catch (IOException e) {
            return ResponseEntity.internalServerError().body("Помилка видалення файлу");
        }
    }

@GetMapping
public String getFlats(
        @RequestParam(required = false) Integer cityId,
        @RequestParam(required = false) Integer regionId,
        @RequestParam(required = false) Double minPrice,
        @RequestParam(required = false) Double maxPrice,
        @RequestParam(required = false) Double minRating,
        @RequestParam(required = false) Double maxRating,
        @RequestParam(required = false) Integer roomsCount,
        @RequestParam(required = false) Integer categoryId,
        Model model) {
    List<Category> categories = flatService.findAllCategories();
    List<Region> regions = flatService.findAllRegions();
    List<Flat> flats = flatService.searchFlats(cityId, regionId, minPrice, maxPrice, minRating, maxRating, roomsCount, categoryId);
    List<Flat> activeFlats = flats.stream()
            .filter(flat -> flat.getStatus() != null && "Активний".equals(flat.getStatus().getName()))
            .toList();

    model.addAttribute("flats", activeFlats);
    model.addAttribute("categories", categories);
    model.addAttribute("regions", regions);
    return "flats";
}

    @GetMapping("/flat")
    public String getFlat(@AuthenticationPrincipal org.springframework.security.core.userdetails.User currentUser, @RequestParam("flatId") Integer flatId, Model model) {
        Optional<Flat> flatOptional = flatRepository.findById(flatId);
        List<String> images = fileStorageService.getImagesById(flatId);
        model.addAttribute("images", images);

        if (currentUser != null) {
            User user = flatService.findByUsername(currentUser.getUsername());
            model.addAttribute("userId", user.getId()); // Додаємо userId окремо для спрощення перевірки
        }

        if (flatOptional.isPresent()) {
            model.addAttribute("flat", flatOptional.get());
            return "flat";
        }

        return "redirect:/flats/";
    }


}
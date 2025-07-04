package org.exam.rentspace.service;

import org.exam.rentspace.model.Photo;
import org.exam.rentspace.repository.FlatRepository;
import org.exam.rentspace.repository.PhotoRepository;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class FileStorageService {

    private final String uploadDir = System.getProperty("user.dir") + "/uploads";
    private final PhotoRepository photoRepository;
    private final FlatRepository flatRepository;

    public FileStorageService(PhotoRepository photoRepository, FlatRepository flatRepository) {
        this.photoRepository = photoRepository;
        this.flatRepository = flatRepository;
    }

    public String saveFile(MultipartFile file, Integer flatId) throws IOException {
        // Створюємо директорію для завантаження, якщо її не існує
        Path uploadPath = Paths.get(uploadDir).toAbsolutePath().normalize();
        Files.createDirectories(uploadPath);

        // унікальне ім'я файлу
        String originalFileName = file.getOriginalFilename();
        String fileExtension = "";

        if (originalFileName != null && originalFileName.contains(".")) {
            fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
        }

        String uniqueFileName = UUID.randomUUID().toString() + fileExtension;

        // Збереження файлу
        Path targetLocation = uploadPath.resolve(uniqueFileName);
        Files.copy(file.getInputStream(), targetLocation, StandardCopyOption.REPLACE_EXISTING);
        Photo photo = new Photo();
        photo.setFlat(flatRepository.findById(flatId).orElse(null));
        photo.setPath(uniqueFileName);
        photoRepository.save(photo);
        return uniqueFileName;
    }

    public List<String> getImagesById(Integer flatId) {
        List<Photo> images = photoRepository.findByFlatId(flatId);
        return images.stream().map(Photo::getPath).collect(Collectors.toList());
    }
    public void deleteFile(String fileName) {
        Photo photo = photoRepository.findByPath(fileName);
        photoRepository.delete(photo);
    }
}
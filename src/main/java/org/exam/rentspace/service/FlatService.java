package org.exam.rentspace.service;

import org.exam.rentspace.model.*;
import org.exam.rentspace.repository.*;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.data.jpa.domain.Specification;
import org.exam.rentspace.specification.FlatSpecification;

import java.util.List;
import java.util.Optional;
import com.github.javafaker.Faker;
import java.util.Locale;
@Service
public class FlatService {
    private final FlatRepository flatRepository;
    private final UserRepository userRepository;
    private final CategoryRepository categoryRepository;
    private final StatusRepository statusRepository;
    private final RegionRepository regionsRepository;
    private final CityRepository citiesRepository;


    public FlatService(FlatRepository flatRepository, UserRepository userRepository, CategoryRepository categoryRepository,
                          StatusRepository statusRepository, RegionRepository regionsRepository, CityRepository citiesRepository) {
        this.flatRepository = flatRepository;
        this.userRepository = userRepository;
        this.categoryRepository = categoryRepository;
        this.statusRepository = statusRepository;
        this.regionsRepository = regionsRepository;
        this.citiesRepository = citiesRepository;
    }
    public List<City> findCitiesByRegion(Integer regionId) {
        return citiesRepository.findByRegionId(regionId);
    }

    public User findByUsername(String username) {
        Optional<User> optionalUser = userRepository.findByLogin(username);
        return optionalUser.orElse(null);
    }
    public void addFlat(User user, Integer regionId, Integer cityId, Integer categoryId,
                        Double price, String name, String description, Integer roomsCount) {
        Flat newFlat = new Flat();
        newFlat.setOwner(user);
        newFlat.setRegion(regionsRepository.findById(regionId).orElse(null));
        newFlat.setCity(citiesRepository.findById(cityId).orElse(null));
        newFlat.setCategory(categoryRepository.findById(categoryId).orElse(null));
        newFlat.setPrice(price);
        newFlat.setName(name);
        newFlat.setDescription(description);
        newFlat.setRoomsCount(roomsCount);
        newFlat.setFlatRating(4.00);
        newFlat.setStatus(statusRepository.findByName("Активний").orElse(null));
        flatRepository.save(newFlat);
    }
    public List<Region> findAllRegions() {
        return regionsRepository.findAll();
    }

    public List<City> findAllCities() {
        return citiesRepository.findAll();
    }
    public Optional<User> getUserById(Long id) {
        return userRepository.findById(id);
    }
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }
    public List<Category> findAllCategories() {return categoryRepository.findAll();}
    public void saveFlat(Flat flat) {

        flatRepository.save(flat);
    }

    public List<Flat> getAllFlats() {
        return flatRepository.findAll();
    }
    public void generateFlat(User user) {
        Faker faker = new Faker(Locale.of("uk-UA"));
        Flat flat = new Flat();
        flat.setName(faker.address().streetName() + ", вул. " + faker.address().buildingNumber() + ", кв. " + faker.number().numberBetween(1, 500));

        flat.setDescription(faker.lorem().paragraph());
        flat.setPrice(faker.number().randomDouble(2, 100, 1000));
        flat.setRoomsCount(faker.random().nextInt(1, 10));
        flat.setFlatRating(4.00);
        flat.setStatus(statusRepository.findByName("Активний").orElse(null));
        flat.setCategory(categoryRepository.findByName("Квартира").orElse(null));
        List<Region> regions = regionsRepository.findAll();
        if (!regions.isEmpty()) {
            flat.setRegion(regions.get(faker.random().nextInt(0, regions.size() - 1)));
        }
        List<City> cities = citiesRepository.findByRegionId(flat.getRegion().getId());
        if (!cities.isEmpty()) {
            flat.setCity(cities.get(faker.random().nextInt(0, cities.size() - 1)));
        }
        flat.setOwner(user);
        flatRepository.save(flat);
    }

    public void deleteFlatById(Integer flatId) {
        flatRepository.deleteById(flatId);
    }
    public List<Status> findAllStatuses() {
        return statusRepository.findAll();
    }
    public void updateFlat(Integer flatId, Integer regionId, Integer cityId, Integer categoryId, Integer statusId,
                           Double price, String name, String description, Integer roomsCount) {
        Optional<Flat> flatOptional = flatRepository.findById(flatId);
        if (flatOptional.isPresent()) {
            Flat flat = flatOptional.get();
            flat.setRegion(regionsRepository.findById(regionId).orElse(null));
            flat.setCity(citiesRepository.findById(cityId).orElse(null));
            flat.setCategory(categoryRepository.findById(categoryId).orElse(null));
            flat.setStatus(statusRepository.findById(statusId).orElse(null)); // Оновлюємо статус
            flat.setPrice(price);
            flat.setName(name);
            flat.setDescription(description);
            flat.setRoomsCount(roomsCount);
            flatRepository.save(flat);
        }
    }
    public List<Flat> searchFlats(Integer cityId, Integer regionId, Double minPrice, Double maxPrice,
                                  Double minRating, Double maxRating, Integer roomsCount, Integer categoryId) {
        Specification<Flat> spec = FlatSpecification.filterFlats(cityId, regionId, minPrice, maxPrice,
                minRating, maxRating, roomsCount, categoryId);
        return flatRepository.findAll(spec);
    }

    public Optional<Flat> getFlatById(Integer flatId) {
        return flatRepository.findById(flatId);
    }
    public List<Flat> getFlatsByOwnerId(Integer userId) {
        return flatRepository.findByOwnerId(userId);
    }
}

package org.exam.rentspace.service;

import org.exam.rentspace.model.User;
import org.exam.rentspace.repository.UserRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.exam.rentspace.model.City;
import org.exam.rentspace.model.Region;
import org.exam.rentspace.repository.CityRepository;
import org.exam.rentspace.repository.RegionRepository;

import java.util.List;
import java.util.Optional;

@Service
public class UserService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final RegionRepository regionsRepository;
    private final CityRepository citiesRepository;

    public UserService(UserRepository userRepository, RegionRepository regionsRepository,
                       CityRepository citiesRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.regionsRepository = regionsRepository;
        this.citiesRepository = citiesRepository;
        this.passwordEncoder = passwordEncoder;
    }


    public void registerUser(User user, Integer regionId, Integer cityId) {
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setUserRating(3.00);
        if (user.getRole() == null || user.getRole().isEmpty()) {
            user.setRole("USER");
        }

        // Пошук регіону за ID
        Region region = regionsRepository.findById(regionId)
                .orElseThrow(() -> new IllegalArgumentException("Регіон не знайдено"));
        user.setRegion(region);

        // Пошук міста за ID
        City city = citiesRepository.findById(cityId)
                .orElseThrow(() -> new IllegalArgumentException("Місто не знайдено"));
        user.setCity(city);

        userRepository.save(user);
    }


    public List<City> findCitiesByRegion(Integer regionId) {
        return citiesRepository.findByRegionId(regionId);
    }

    public User findByUsername(String username) {
        Optional<User> optionalUser = userRepository.findByLogin(username);
        return optionalUser.orElse(null);
    }


    public List<Region> findAllRegions() {
        return regionsRepository.findAll();
    }

    public List<City> findAllCities() {
        return citiesRepository.findAll();
    }
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }
    public Optional<User> getUserById(Long id) {
        return userRepository.findById(id);
    }
    public User saveUser(User user) {
        return userRepository.save(user);
    }

}
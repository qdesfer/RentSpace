package org.exam.rentspace.specification;

import org.springframework.data.jpa.domain.Specification;
import jakarta.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.List;
import org.exam.rentspace.model.Flat;

public class FlatSpecification {
    public static Specification<Flat> filterFlats(Integer cityId, Integer regionId, Double minPrice, Double maxPrice,
                                                  Double minRating, Double maxRating, Integer roomsCount, Integer categoryId) {
        return (root, query, criteriaBuilder) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (cityId != null) {
                predicates.add(criteriaBuilder.equal(root.get("city").get("id"), cityId));
            }
            if (regionId != null) {
                predicates.add(criteriaBuilder.equal(root.get("region").get("id"), regionId));
            }
            if (minPrice != null) {
                predicates.add(criteriaBuilder.greaterThanOrEqualTo(root.get("price"), minPrice));
            }
            if (maxPrice != null) {
                predicates.add(criteriaBuilder.lessThanOrEqualTo(root.get("price"), maxPrice));
            }
            if (minRating != null) {
                predicates.add(criteriaBuilder.greaterThanOrEqualTo(root.get("flatRating"), minRating));
            }
            if (maxRating != null) {
                predicates.add(criteriaBuilder.lessThanOrEqualTo(root.get("flatRating"), maxRating));
            }
            if (roomsCount != null) {
                predicates.add(criteriaBuilder.equal(root.get("roomsCount"), roomsCount));
            }
            if (categoryId != null) {
                predicates.add(criteriaBuilder.equal(root.get("category").get("id"), categoryId));
            }

            return criteriaBuilder.and(predicates.toArray(new Predicate[0]));
        };
    }
}
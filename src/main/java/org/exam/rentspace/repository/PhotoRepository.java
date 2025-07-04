package org.exam.rentspace.repository;

import org.exam.rentspace.model.Photo;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PhotoRepository extends JpaRepository<Photo, Integer> {
    List<Photo> findByFlatId(Integer flatId);

    Photo findByPath(String fileName);
}
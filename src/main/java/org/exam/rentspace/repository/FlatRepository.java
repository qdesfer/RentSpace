package org.exam.rentspace.repository;

import org.exam.rentspace.model.Flat;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;

import java.util.List;

@Repository
public interface FlatRepository extends JpaRepository<Flat, Integer>, JpaSpecificationExecutor<Flat> {

    List<Flat> findByOwnerId(Integer owner_id);
    List<Flat> findByOwnerIdAndStatus_Id(Integer owner_id, Integer status_id);
}

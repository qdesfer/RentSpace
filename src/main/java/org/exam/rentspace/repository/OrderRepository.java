package org.exam.rentspace.repository;

import org.exam.rentspace.model.Ordering;
import org.exam.rentspace.model.Status;
import org.exam.rentspace.model.User;
import org.exam.rentspace.model.Status;
import org.springframework.data.domain.Limit;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface OrderRepository extends JpaRepository<Ordering, Integer> {
    List<Ordering> findByUserAndFlat_Status(User user, Status status);
    List<Ordering> findByFlat_OwnerAndFlat_Status(User user, Status status);

}

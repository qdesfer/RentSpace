package org.exam.rentspace.repository;

import org.exam.rentspace.model.Ordering;
import org.exam.rentspace.model.Review;
import org.exam.rentspace.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ReviewRepository extends JpaRepository<Review, Integer> {
    List<Review> findByToUser_Id(Integer toUserId);
    List<Review> findByOrder_Id(Integer orderId);

    List<Review> findByOrder(Ordering order);
}

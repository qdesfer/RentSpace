package org.exam.rentspace.service;

import org.springframework.stereotype.Service;
import org.exam.rentspace.repository.FlatRepository;
import org.exam.rentspace.repository.OrderRepository;
import org.exam.rentspace.repository.UserRepository;
import org.exam.rentspace.repository.ReviewRepository;
import org.exam.rentspace.repository.StatusRepository;
import org.exam.rentspace.model.Status;
import org.exam.rentspace.model.Review;
import org.exam.rentspace.model.Flat;
import org.exam.rentspace.model.Ordering;
import org.exam.rentspace.model.User;

import java.time.LocalDate;
import java.util.List;

@Service
public class OrderService {
    private final OrderRepository orderRepository;
    private final FlatRepository flatRepository;
    private final UserRepository userRepository;
    private final ReviewRepository reviewRepository;
    private final StatusRepository statusRepository;

    public OrderService(OrderRepository orderRepository, FlatRepository flatRepository, UserRepository userRepository,
                        ReviewRepository reviewRepository, StatusRepository statusRepository) {
        this.orderRepository = orderRepository;
        this.flatRepository = flatRepository;
        this.userRepository = userRepository;
        this.reviewRepository = reviewRepository;
        this.statusRepository = statusRepository;
    }

    public List<Ordering> findAllOrdersByUserAndStatus(User user, String statusName) {
        Status status = statusRepository.findByName(statusName).orElse(null);
        return orderRepository.findByUserAndFlat_Status(user, status);
    }

    public void addOrder(Integer flatId, Integer userId, String startDate, Integer monthsCount) {
        Flat flat = flatRepository.findById(flatId).orElse(null);
        User user = userRepository.findById(Long.valueOf(userId)).orElse(null);
        Status status = statusRepository.findByName("Здається").orElse(null);
        if (flat != null) {
            flat.setStatus(status);
            flatRepository.save(flat);
        }

        Ordering newOrder = new Ordering();
        newOrder.setFlat(flat);
        newOrder.setUser(user);
        newOrder.setStartDate(LocalDate.parse(startDate));
        newOrder.setMonthCount(monthsCount);
        orderRepository.save(newOrder);


    }

    public void addReview(Integer orderId, Integer fromId, Integer toId, Integer rating, String comment, String statusName) {

        Ordering order = orderRepository.findById(orderId).orElse(null);
        User fromUser = userRepository.findById(Long.valueOf(fromId)).orElse(null);
        User toUser = userRepository.findById(Long.valueOf(toId)).orElse(null);
        Review newReview = new Review();
        newReview.setOrder(order);
        newReview.setFromUser(fromUser);
        newReview.setToUser(toUser);
        newReview.setRating(rating);
        newReview.setText(comment);
        reviewRepository.save(newReview);
        List<Review> reviews = reviewRepository.findByOrder(order);

        Status status = statusRepository.findByName(statusName).orElse(null);
        Flat flat = null;
        if (order != null) {
            flat = order.getFlat();
            if(reviews.size() == 2) {
                Status status1 = statusRepository.findByName("Активний").orElse(null);
                flat.setStatus(status1);
            }
            else {
                flat.setStatus(status);
            }
            flatRepository.save(flat);
        }
        changeStatusOrder(orderId);
    }
    public void changeStatusOrder(Integer orderId) {
        Ordering order = orderRepository.findById(orderId).orElse(null);
        List<Review> reviews = reviewRepository.findByOrder_Id(orderId);
        if(order == null) {
            return;
        }
        if (reviews.size() == 2) {
            order.setMonthCount(-1);
        }
        else if (reviews.size() == 1) {
            order.setMonthCount(0);
        }
        orderRepository.save(order);
    }

    public void avgRatingUser(Integer toId) {
        User toUser = userRepository.findById(Long.valueOf(toId)).orElse(null);
        if (toUser == null) {
            return;
        }

        List<Review> reviews = reviewRepository.findByToUser_Id(toId);
        if (reviews.isEmpty()) {
            toUser.setUserRating(0.0);
        }
        else {
            double avgRating = reviews.stream()
                    .mapToInt(Review::getRating)
                    .average()
                    .orElse(0.0);
            toUser.setUserRating(avgRating);
        }

        userRepository.save(toUser);
    }
    public void avgRatingFlat(Integer orderId) {
        Ordering order = orderRepository.findById(orderId).orElse(null);
        if (order == null) {
            return;
        }
        Flat flat = order.getFlat();
        List<Review> reviews = reviewRepository.findByOrder_Id(orderId);
        if (reviews.isEmpty()) {
            flat.setFlatRating(0.0);
        }
        else {
            double avgRating = reviews.stream()
                    .mapToInt(Review::getRating)
                    .average()
                    .orElse(0.0);
            flat.setFlatRating(avgRating);
        }
        flatRepository.save(flat);
    }

    public List<Ordering> findAllOrdersByOwnerAndStatus(User user, Integer statusId) {
        Status status = statusRepository.findById(statusId).orElse(null);
        return orderRepository.findByFlat_OwnerAndFlat_Status(user, status);
    }
}

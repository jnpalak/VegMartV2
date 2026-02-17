package com.yash.vegmart.dao;

import com.yash.vegmart.model.*;

import java.util.List;
import java.util.Map;

public interface OrderDAO {
    int saveOrder(Order order);
    List<Order> getOrdersByUser(int userId);
    List<Order> getAllOrders();
    boolean updateOrderStatus(int orderId, String status);
    void savePayment(Payment payment);
    Order placeOrder(User user, Map<Integer, CartItem> cart, String paymentMode, double totalAmount);
    Order getOrderById(int orderId);
}
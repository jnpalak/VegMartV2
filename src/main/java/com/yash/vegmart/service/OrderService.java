
package com.yash.vegmart.service;

import com.yash.vegmart.model.CartItem;
import com.yash.vegmart.model.Order;
import com.yash.vegmart.model.Payment;
import com.yash.vegmart.model.User;

import java.util.List;
import java.util.Map;

public interface OrderService {


    Order placeOrder(User user, Map<Integer, CartItem> cart, String paymentMode, double totalAmount);

    List<Order> getAllOrders();

    int saveOrder(Order order);

    List<Order> getOrdersByUser(int userId);

    boolean updateOrderStatus(int orderId, String status);

    void savePayment(Payment payment);

    Order getOrderById(int orderId);
}

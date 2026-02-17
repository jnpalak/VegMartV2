package com.yash.vegmart.daoimpl;

import com.yash.vegmart.dao.OrderDAO;
import com.yash.vegmart.model.*;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.Date;
import java.util.List;
import java.util.Map;

@Repository
public class OrderDAOImpl implements OrderDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public int saveOrder(Order order) {
        return (int) sessionFactory
                .getCurrentSession()
                .save(order);
    }

    @Override
    public List<Order> getOrdersByUser(int userId) {
        return sessionFactory
                .getCurrentSession()
                .createQuery(
                        "FROM Order o WHERE o.user.userId = :uid ORDER BY o.orderDate DESC",
                        Order.class
                )
                .setParameter("uid", userId)
                .list();
    }

    @Override
    public List<Order> getAllOrders() {
        return sessionFactory
                .getCurrentSession()
                .createQuery(
                        "FROM Order o ORDER BY o.orderDate DESC",
                        Order.class
                )
                .list();
    }

    @Override
    public boolean updateOrderStatus(int orderId, String status) {

        Order order = sessionFactory
                .getCurrentSession()
                .get(Order.class, orderId);

        if (order != null) {
            order.setStatus(status);
            sessionFactory.getCurrentSession().update(order);
            return true;
        }
        return false;
    }

    @Override
    public Order placeOrder(
            User user,
            Map<Integer, CartItem> cart,
            String paymentMode,
            double totalAmount
    ) {

        Order order = new Order();
        order.setUser(user);
        order.setOrderDate(new Date());
        order.setTotalAmount(totalAmount);
        order.setPaymentMode(paymentMode);
        order.setStatus("Order Processing");

        sessionFactory.getCurrentSession().save(order);

        for (CartItem ci : cart.values()) {

            Vegetable veg = sessionFactory
                    .getCurrentSession()
                    .get(Vegetable.class, ci.getVegetableId());

            if (veg == null) continue;

            if (veg.getQuantityInStock() < ci.getQuantity()) {
                throw new RuntimeException(
                        "Not enough stock for " + veg.getName()
                );
            }

            veg.setQuantityInStock(
                    veg.getQuantityInStock() - ci.getQuantity()
            );
            sessionFactory.getCurrentSession().update(veg);

            OrderItem item = new OrderItem();
            item.setOrder(order);
            item.setVegetable(veg);
            item.setQuantity(ci.getQuantity());

            sessionFactory.getCurrentSession().save(item);
        }

        return order;
    }

    @Override
    public void savePayment(Payment payment) {
        sessionFactory
                .getCurrentSession()
                .save(payment);
    }

    @Override
    public Order getOrderById(int orderId) {
        return sessionFactory
                .getCurrentSession()
                .get(Order.class, orderId);
    }
}

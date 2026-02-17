package com.yash.vegmart.controller;

import com.yash.vegmart.model.Order;
import com.yash.vegmart.model.User;
import com.yash.vegmart.service.OrderService;
import com.yash.vegmart.utilities.EmailUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
    public class UpdateOrderStatusController{

        @Autowired
        private OrderService orderService;

        @PostMapping("/updateOrderStatus")
        public String updateOrderStatus(
                @RequestParam("orderId") int orderId,
                @RequestParam("status") String newStatus,
                HttpSession session
        ) {

            try {
                boolean updated = orderService.updateOrderStatus(orderId, newStatus);

                if (updated) {
                    session.setAttribute("msg", "Order status updated successfully!");

                    if ("Order Delivered".equalsIgnoreCase(newStatus)) {

                        Order order = orderService.getOrderById(orderId);
                        User user = order.getUser();

                        String subject = "VegMart - Your Order Has Been Delivered";
                        String message =
                                "Hello " + user.getName() + ",\n\n" +
                                        "Your order has been successfully delivered.\n\n" +
                                        "Order ID: PROD-ORD-00" + orderId + "\n" +
                                        "Total Amount: ₹" + order.getTotalAmount() + "\n\n" +
                                        "Thank you for shopping with VegMart.\n" +
                                        "We hope to serve you again soon!\n\n" +
                                        "Regards,\nVegMart Team";

                        EmailUtil.sendEmail(user.getEmail(), subject, message);
                    }

                } else {
                    session.setAttribute("msg", "Failed to update order status!");
                }

                return "redirect:/admin/orders";

            } catch (Exception e) {
                e.printStackTrace();
                return "redirect:/admin/orders";
            }
        }
    }

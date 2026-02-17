package com.yash.vegmart.controller;

import com.yash.vegmart.model.Order;
import com.yash.vegmart.model.User;
import com.yash.vegmart.service.OrderService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class UserOrderController {

    @Autowired
    private OrderService orderService;

    @GetMapping("/user/orders")
    public String userOrders(HttpSession session, Model model)
    {

        User user = (User) session.getAttribute("userObj");
        if (user == null) {
            return "redirect:/user/login";
        }
        List<Order> orders = orderService.getOrdersByUser(user.getUserId());

        model.addAttribute("orders", orders);

        return "orders";
    }
}

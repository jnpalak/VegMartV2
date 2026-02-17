package com.yash.vegmart.controller;

import com.yash.vegmart.model.Order;
import com.yash.vegmart.model.User;
import com.yash.vegmart.service.CategoryService;
import com.yash.vegmart.service.OrderService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminDashboard {

    @Autowired
    private CategoryService categoryService;
    @Autowired
    private OrderService orderService;

    @GetMapping("/dashboard")
    public String adminDashboard(HttpSession session, Model model)
    {
        User user = (User) session.getAttribute("userObj");
        if (user == null || !"admin".equals(user.getUserType())) {
            return "redirect:/user/login";
        }
        model.addAttribute("catList", categoryService.getCategory());
        return "admin";
    }
    @GetMapping("/orders")
    public String adminOrders(HttpSession session, Model model) {
        User user = (User) session.getAttribute("userObj");
        if (user == null || !"admin".equals(user.getUserType())) {
            return "redirect:/user/login";
        }
        List<Order> orders = orderService.getAllOrders();
        model.addAttribute("orders", orders);

        return "admin_orders";
    }

}

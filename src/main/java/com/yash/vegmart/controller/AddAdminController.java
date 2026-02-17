package com.yash.vegmart.controller;

import com.yash.vegmart.model.User;
import com.yash.vegmart.model.Vegetable;
import com.yash.vegmart.service.ProductService;
import com.yash.vegmart.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AddAdminController {

    @Autowired
    private UserService userService;
    @Autowired
    private ProductService productService;

    @PostMapping("/add")
    public String addAdmin(User admin, HttpSession session)
    {

        if (userService.emailExists(admin.getEmail())) {
            session.setAttribute("msg", "Email already exists!");
            return "redirect:/admin/addAdmin";
        }
        admin.setUserType("admin");
        admin.setAddress("N/A");

        Integer id = userService.registerUser(admin);
        if (id != null && id > 0) {
            session.setAttribute("success", "Admin added successfully!");
        } else {
            session.setAttribute("error", "Failed to register admin!");
        }
        return "redirect:/admin/addAdmin";
    }

    @GetMapping("/addAdmin")
    public String showAddAdminPage(Model model) {
        model.addAttribute("adminList", userService.getAllUsers());
        return "addAdmin";
    }

    @GetMapping("/users")
    public String viewUsers(HttpSession session, Model model) {

        User admin = (User) session.getAttribute("userObj");
        if (admin == null || !"admin".equals(admin.getUserType())) {
            return "redirect:/user/login";
        }

        List<User> users = userService.getAllUsers();
        model.addAttribute("users", users);
        return "manageUsers";
    }
    @GetMapping("/products")
    public String viewProducts(HttpSession session, Model model) {

        User admin = (User) session.getAttribute("userObj");

        if (admin == null || !"admin".equals(admin.getUserType())) {
            return "redirect:/user/login";
        }

        List<Vegetable> vegList = productService.getAllProducts();
        model.addAttribute("vegList", vegList);

        return "viewProducts";
    }



}

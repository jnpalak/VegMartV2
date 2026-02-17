package com.yash.vegmart.controller;


import com.yash.vegmart.model.User;
import com.yash.vegmart.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class LoginController {

    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String loginUser(@RequestParam("email") String email,
                            @RequestParam("password") String password,
                            HttpSession session,
                            Model model) {

        User user = userService.loginUser(email, password);

        if (user == null) {
            model.addAttribute("error", "Invalid email or password");
            return "login";
        }

        session.setAttribute("userObj", user);

        if ("admin".equalsIgnoreCase(user.getUserType())) {
            return "redirect:/admin/dashboard";
        } else if ("normal".equalsIgnoreCase(user.getUserType())) {
            return "redirect:/index";
        }

        model.addAttribute("error", "Unknown user type");
        return "login";
    }


}

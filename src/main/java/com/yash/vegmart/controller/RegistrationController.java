package com.yash.vegmart.controller;

import com.yash.vegmart.model.User;
import com.yash.vegmart.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/user")
public class RegistrationController {

    @Autowired
    private UserService userService;

    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(User user, Model model) {

        if (userService.emailExists(user.getEmail())) {
            model.addAttribute("emailerror", "Email already registered");
            return "register";
        }

        user.setUserType("normal");
        userService.registerUser(user);

        model.addAttribute("msg", "Registration successful!");
        return "login";
    }
}

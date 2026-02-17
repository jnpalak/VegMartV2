package com.yash.vegmart.controller;

import com.yash.vegmart.model.User;
import com.yash.vegmart.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class UpdateProfileController {

    @Autowired
    private UserService userService;

    @GetMapping("/profile")
    public String showProfile(HttpSession session) {

        if (session.getAttribute("userObj") == null) {
            return "redirect:/user/login";
        }

        return "profile";
    }

    @PostMapping("/user/update-profile")
    public String updateProfile(
            @RequestParam("name") String name,
            @RequestParam("mobile") String mobile,
            @RequestParam("email") String email,
            @RequestParam("address") String address,HttpSession session
    ) {

        User user = (User) session.getAttribute("userObj");

        if (user == null) {
            session.setAttribute("msg", "Please login first!");
            return "redirect:/user/login";
        }

        if (email == null || email.trim().isEmpty()) {
            email = user.getEmail();
        }

        user.setName(name);
        user.setMobile(mobile);
        user.setEmail(email);
        user.setAddress(address);

        boolean updated = userService.updateUser(user);

        if (updated) {
            session.setAttribute("success", "Profile updated successfully!");
            session.setAttribute("userObj", user);
        } else {
            session.setAttribute("error", "Something went wrong. Try again.");
        }

        return "redirect:/profile";
    }
}

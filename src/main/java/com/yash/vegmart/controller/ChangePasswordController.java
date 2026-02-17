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
public class ChangePasswordController {

    @Autowired
    private UserService userService;

    @GetMapping("/change-password")
    public String showChangePasswordPage(HttpSession session) {

        User user = (User) session.getAttribute("userObj");

        if (user == null) {
            return "redirect:/user/login";
        }

        return "password";
    }
    @PostMapping("/change-password")
    public String changePassword(
            @RequestParam("oldPassword") String oldPassword,
            @RequestParam("newPassword") String newPassword,
            HttpSession session
    ) {

        User user = (User) session.getAttribute("userObj");

        if (user == null) {
            session.setAttribute("msg", "Please login first!");
            return "redirect:/login";
        }

        if (!user.getPassword().equals(oldPassword)) {
            session.setAttribute("error", "Old password is incorrect!");
            return "redirect:/profile";
        }


        user.setPassword(newPassword);
        boolean updated = userService.updateUser(user);

        if (updated) {
            session.setAttribute("success", "Password updated successfully!");
            session.setAttribute("userObj", user); // refresh session
        } else {
            session.setAttribute("error", "Password update failed!");
        }

        return "redirect:/profile";
    }

}


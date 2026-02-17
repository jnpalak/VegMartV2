package com.yash.vegmart.controller;

import com.yash.vegmart.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class DeleteUserController {

    @Autowired
    private UserService userService;

    @PostMapping("/admin/deleteuser")
    public String deleteUser(
            @RequestParam("uid") int uid,
            HttpSession session) {

        boolean deleted = userService.deleteUser(uid);

        if (deleted) {
            session.setAttribute("success",
                    "User deleted successfully!");
        } else {
            session.setAttribute("error",
                    "Unable to delete user!");
        }

        return "redirect:/admin/users";
    }
}


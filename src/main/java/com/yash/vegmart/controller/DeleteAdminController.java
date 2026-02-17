package com.yash.vegmart.controller;

import com.yash.vegmart.model.User;
import com.yash.vegmart.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class DeleteAdminController {

    @Autowired
    private UserService userService;

    @PostMapping("/admin/delete")
    public String deleteAdmin(
            @RequestParam("adminId") int adminId,
            HttpSession session) {


        User admin = userService.getUserById(adminId);

        if (admin != null && "admin".equals(admin.getUserType())) {

            boolean deleted = userService.deleteAdmin(adminId);

            if (deleted) {
                session.setAttribute("successAdmin",
                        "Admin deleted successfully!");
            } else {
                session.setAttribute("errorAdmin",
                        "Unable to delete admin. Try again.");
            }

        } else {
            session.setAttribute("errorAdmin",
                    "Invalid admin selected!");
        }

        return "redirect:/admin/addAdmin";
    }
}

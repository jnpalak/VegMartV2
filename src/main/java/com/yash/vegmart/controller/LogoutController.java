package com.yash.vegmart.controller;


import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class LogoutController {

    @GetMapping("/logout")
    public String logout(HttpSession session) {

        if (session != null) {
            session.removeAttribute("cart");
            session.removeAttribute("cartCount");
            session.removeAttribute("cartTotal");
            session.removeAttribute("userObj");
            session.invalidate();
        }

        return "redirect:/";
    }
}

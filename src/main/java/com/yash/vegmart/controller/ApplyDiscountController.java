package com.yash.vegmart.controller;

import com.yash.vegmart.service.ProductService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class ApplyDiscountController {

    @Autowired
    private ProductService productService;

    @PostMapping("/apply-discount")
    public String applyDiscount(
            @RequestParam("pid") int pid,
            @RequestParam("discount") int discount,
            HttpSession session
    ) {


        if (discount < 0 || discount > 90) {
            session.setAttribute("msg", "Invalid discount");
            return "redirect:/applyDiscount?pid=" + pid;
        }

        boolean updated = productService.updateDiscount(pid, discount);

        if (updated) {
            session.setAttribute("msg", "Discount applied successfully!");
            return "redirect:/admin/products";
        } else {
            session.setAttribute("msg", "Failed to apply discount");
            return "redirect:/applyDiscount?pid=" + pid;
        }
    }
    @GetMapping("/apply-discount")
    public String showApplyDiscountPage(
            @RequestParam("pid") int pid,
            Model model,
            HttpSession session
    ) {

        Object user = session.getAttribute("userObj");
        if (user == null) {
            return "redirect:/user/login";
        }

        model.addAttribute("product",
                productService.getProductById(pid));

        return "applyDiscount";   // JSP name
    }

}

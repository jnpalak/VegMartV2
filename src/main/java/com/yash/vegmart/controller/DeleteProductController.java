package com.yash.vegmart.controller;

import com.yash.vegmart.service.ProductService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class DeleteProductController {

    @Autowired
    private ProductService productService;

    @GetMapping("/product/delete")
    public String deleteProduct(
            @RequestParam("pid") int pid,
            HttpSession session) {

        boolean success = productService.deleteProduct(pid);

        if (success) {
            session.setAttribute("msg",
                    "Product deleted successfully!");
        } else {
            session.setAttribute("error",
                    "Failed to delete product!");
        }

        return "redirect:/viewProducts";
    }
}


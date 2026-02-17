package com.yash.vegmart.controller;

import com.yash.vegmart.model.CartItem;
import com.yash.vegmart.model.Vegetable;
import com.yash.vegmart.service.ProductService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import javax.servlet.http.HttpSession;
import java.util.Map;

@Controller
public class CheckoutController {

    @Autowired
    private ProductService productService;

    @PostMapping("/checkout")
    @Transactional
    public String checkout(HttpSession session) {

        Map<Integer, CartItem> cart =
                (Map<Integer, CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            return "redirect:/cart";
        }

        for (CartItem item : cart.values()) {

            Vegetable v = productService.getProductById(item.getVegetableId());

            if (v == null) continue;

            int newStock = v.getQuantityInStock() - item.getQuantity();

            if (newStock < 0) {
                session.setAttribute("error",
                        "Insufficient stock for " + v.getName());
                return "redirect:/cart";
            }

            v.setQuantityInStock(newStock);
            productService.updateProduct(v);
        }


        cart.clear();
        session.removeAttribute("cartCount");
        session.removeAttribute("cartTotal");

        return "redirect:/checkout";
    }

    @GetMapping("/checkout")
    public String showCheckoutPage(HttpSession session) {
        return "checkout";
    }
}

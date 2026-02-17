package com.yash.vegmart.controller;

import com.yash.vegmart.model.CartItem;
import com.yash.vegmart.model.Vegetable;
import com.yash.vegmart.service.ProductService;
import com.yash.vegmart.utilities.CartUtils;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.Map;

@Controller
public class AddToCartController {

    @Autowired
    private ProductService productService;

    @GetMapping("/add-to-cart")
    public String addToCart(
            @RequestParam("vid") int vid,
            @RequestParam(value = "qty", required = false, defaultValue = "1") int qty,
            HttpSession session,
            HttpServletRequest request
    ) {

        qty = Math.max(1, qty);

        Vegetable veg = productService.getProductById(vid);
        if (veg == null) {
            return redirectBack(request);
        }

        Map<Integer, CartItem> cart =
                (Map<Integer, CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new HashMap<>();
        }

        if (cart.containsKey(vid)) {
            CartItem item = cart.get(vid);
            item.setQuantity(item.getQuantity() + qty);
        } else {
            double unitPrice =
                    veg.getPriceAfterDis() > 0 ? veg.getPriceAfterDis() : veg.getPrice();

            CartItem item = new CartItem(
                    veg.getVegetableId(),
                    veg.getName(),
                    veg.getpImage(),
                    unitPrice,
                    qty,
                    veg.getQuantityInStock()
            );
            cart.put(vid, item);
        }

        session.setAttribute("cart", cart);
        session.setAttribute("cartCount", CartUtils.getTotalItems(cart));
        session.setAttribute("cartTotal", CartUtils.getCartTotal(cart));

        return redirectBack(request);
    }

    @PostMapping("/add-to-cart")
    public String addToCartPost(
            @RequestParam("vid") int vid,
            @RequestParam(value = "qty", required = false, defaultValue = "1") int qty,
            HttpSession session,
            HttpServletRequest request
    ) {
        return addToCart(vid, qty, session, request);
    }

    private String redirectBack(HttpServletRequest request) {
        String referer = request.getHeader("Referer");
        return "redirect:" + (referer != null ? referer : "/");
    }
}

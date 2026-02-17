package com.yash.vegmart.controller;

import com.yash.vegmart.model.CartItem;
import com.yash.vegmart.utilities.CartUtils;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.Map;

@Controller
@RequestMapping("/cart")
public class DecreaseQuantityController {

    @PostMapping("/decrease")
    @ResponseBody
    public String decreaseQuantity(
            @RequestParam("vid") int vid,
            HttpSession session
    ) {

        Map<Integer, CartItem> cart =
                (Map<Integer, CartItem>) session.getAttribute("cart");

        if (cart == null || !cart.containsKey(vid)) {
            return "0,0,0";
        }

        CartItem item = cart.get(vid);

        if (item.getQuantity() > 1) {
            item.setQuantity(item.getQuantity() - 1);
        }

        session.setAttribute("cart", cart);

        int newQty = item.getQuantity();
        double newTotal = item.getTotalPrice();
        double grandTotal = CartUtils.getCartTotal(cart);

        return newQty + "," + newTotal + "," + grandTotal;
    }
}

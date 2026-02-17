package com.yash.vegmart.controller;

import com.yash.vegmart.model.CartItem;
import com.yash.vegmart.utilities.CartUtils;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.Map;

@Controller
@RequestMapping("/cart")
public class RemoveFromCartController {

    @PostMapping("/remove")
    @ResponseBody
    public String removeItem(
            @RequestParam("vid") int vid,
            HttpSession session
    ) {

        Map<Integer, CartItem> cart =
                (Map<Integer, CartItem>) session.getAttribute("cart");

        if (cart == null || !cart.containsKey(vid)) {
            return "0,0";
        }

        cart.remove(vid);

        session.setAttribute("cart", cart);

        double grandTotal = CartUtils.getCartTotal(cart);
        int cartCount = cart.size();

        return grandTotal + "," + cartCount;
    }
}

package com.yash.vegmart.controller;

import com.yash.vegmart.model.CartItem;
import com.yash.vegmart.utilities.CartUtils;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.Map;

@Controller
public class UpdateCartController {

    @PostMapping("/updateCart")
    public String updateCart(
            @RequestParam(value = "vid", required = false) Integer vid,
            @RequestParam(value = "qty", required = false) Integer qty,
            HttpSession session
    ) {

        if (vid == null || qty == null) {
            return "redirect:/cart.jsp";
        }

        qty = Math.max(1, qty);

        @SuppressWarnings("unchecked")
        Map<Integer, CartItem> cart =
                (Map<Integer, CartItem>) session.getAttribute("cart");

        if (cart != null && cart.containsKey(vid)) {
            CartItem item = cart.get(vid);
            item.setQuantity(qty);

            session.setAttribute("cart", cart);
            session.setAttribute("cartCount", CartUtils.getTotalItems(cart));
            session.setAttribute("cartTotal", CartUtils.getCartTotal(cart));
        }

        return "redirect:/cart.jsp";
    }
}

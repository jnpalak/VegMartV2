package com.yash.vegmart.controller;

import com.yash.vegmart.model.CartItem;
import com.yash.vegmart.model.User;
import com.yash.vegmart.service.OrderService;
import com.yash.vegmart.utilities.EmailUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.util.Map;

@Controller
public class PlaceOrderController {

    @Autowired
    private OrderService orderService;

    @PostMapping("/order/place")
    public String placeOrder(HttpServletRequest request, HttpSession session) {

        User user = (User) session.getAttribute("userObj");

        Map<Integer, CartItem> cart =
                (Map<Integer, CartItem>) session.getAttribute("cart");


        if (user == null || cart == null || cart.isEmpty()) {
            return "redirect:/user/login";
        }

        String paymentMode = request.getParameter("paymentMode");
        double amount = 0;
        for (CartItem ci : cart.values()) {
            amount += ci.getTotalPrice();
        }

        double shipping = (amount > 500) ? 0 : 50;
        double tax = amount * 0.05;
        double totalAmount = amount + shipping + tax;

        if ("ONLINE".equals(paymentMode)) {

            int razorpayAmount = (int) (totalAmount * 100);

            session.setAttribute("amountToPay", totalAmount);
            session.setAttribute("razorpayAmount", razorpayAmount);
            session.setAttribute("cart", cart);

            return "redirect:/payment";
        }


        session.setAttribute("lastPaymentMode", paymentMode);
        orderService.placeOrder(user, cart, paymentMode, totalAmount);


        String subject = "VegMart - Order Placed Successfully";
        String message =
                "Hello " + user.getName() + ",\n\n" +
                        "Your order has been placed successfully.\n\n" +
                        "Total Amount: ₹" + totalAmount + "\n" +
                        "Payment Mode: " + paymentMode + "\n\n" +
                        "You will receive another email once your order is delivered.\n\n" +
                        "Thank you for shopping with VegMart!\n\n" +
                        "Regards,\nVegMart Team";

        EmailUtil.sendEmail(user.getEmail(), subject, message);

        session.removeAttribute("cart");

        return "redirect:/thankyou";
    }
    @GetMapping("/payment")
    public String showPaymentPage(HttpSession session) {

        if (session.getAttribute("amountToPay") == null) {
            return "redirect:/cart";
        }

        return "payment";
    }
    @GetMapping("/thankyou")
    public String showThankYouPage(HttpSession session) {

        return "thankyou";
    }

}

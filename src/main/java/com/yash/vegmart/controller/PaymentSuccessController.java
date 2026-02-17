package com.yash.vegmart.controller;

import com.yash.vegmart.model.CartItem;
import com.yash.vegmart.model.Order;
import com.yash.vegmart.model.Payment;
import com.yash.vegmart.model.User;
import com.yash.vegmart.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.util.Map;

@Controller
public class PaymentSuccessController {

    @Autowired
    private OrderService orderService;

    @PostMapping("/payment/success")
    public String paymentSuccess(HttpServletRequest request, HttpSession session) {

        User user = (User) session.getAttribute("userObj");

        Map<Integer, CartItem> cart =
                (Map<Integer, CartItem>) session.getAttribute("cart");

        Double amount = (Double) session.getAttribute("amountToPay");

        String razorpayPaymentId =
                request.getParameter("razorpay_payment_id");


        if (user == null || cart == null || amount == null || razorpayPaymentId == null) {
            return "redirect:/payment_failed";
        }

        Order order = orderService.placeOrder(
                user,
                cart,
                "ONLINE",
                amount
        );


        Payment payment = new Payment();
        payment.setOrder(order);
        payment.setUserId(user.getUserId());
        payment.setRazorpayPaymentId(razorpayPaymentId);
        payment.setPaymentMethod("ONLINE");
        payment.setPaymentStatus("SUCCESS");
        payment.setAmount(amount);

        orderService.savePayment(payment);


        session.setAttribute("lastPaymentMode", "ONLINE");
        session.removeAttribute("cart");
        session.removeAttribute("amountToPay");
        session.removeAttribute("razorpayAmount");

        return "redirect:/thankyou";
    }
}


package com.food.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;

import com.tap.daoimp.OrderItemDAOImp;
import com.tap.daoimp.OrderTableDAOImp;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.OrderItem;
import com.tap.model.OrderTable;
import com.tap.model.User;
import com.tap.service.OrderUtil;
import com.tap.service.RazorpayService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.html");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");
        Integer restaurantid = (Integer) session.getAttribute("restaurantid");

        if (cart == null || cart.getItems().isEmpty() || restaurantid == null) {
            resp.sendRedirect("cart.jsp");
            return;
        }

        String paymentMethod = req.getParameter("paymentMethod");

        if (!OrderUtil.isValidMethod(paymentMethod)) {
            resp.sendRedirect("checkout.jsp");
            return;
        }

        boolean online = !"COD".equals(paymentMethod);

        BigDecimal totalAmount = OrderUtil.grandTotal(cart);

        // Online payment: create the Razorpay order first
        String rzpOrderId = null;

        if (online) {

            if (!RazorpayService.isConfigured()) {
                System.out.println("RAZORPAY_KEY_ID / RAZORPAY_KEY_SECRET not set");
                resp.sendRedirect("checkout.jsp?error=payment");
                return;
            }

            try {
                rzpOrderId = RazorpayService.createOrder(
                        totalAmount, "crv_" + System.currentTimeMillis());

            } catch (Exception e) {
                e.printStackTrace();
                resp.sendRedirect("checkout.jsp?error=payment");
                return;
            }
        }

        // Save the order
        OrderTable ordertable = new OrderTable();

        ordertable.setUserid(user.getUserId());
        ordertable.setRestaurantid(restaurantid);
        ordertable.setTotalamount(totalAmount);
        ordertable.setStatus(online ? "PENDING_PAYMENT" : "PLACED");
        ordertable.setPaymentmethod(paymentMethod);

        int orderid = new OrderTableDAOImp().addOrderTable(ordertable);

        OrderItemDAOImp orderitemdaoimp = new OrderItemDAOImp();

        for (CartItem cartitem : cart.getItems().values()) {

            int quantity = cartitem.getQuantity();

            OrderItem orderitem = new OrderItem();

            orderitem.setOrderid(orderid);
            orderitem.setMenuid(cartitem.getMenuId());
            orderitem.setQuantity(quantity);
            orderitem.setItemtotal(BigDecimal.valueOf(
                    cartitem.getPrice() * quantity));

            orderitemdaoimp.addOrderItem(orderitem);
        }

        // Online payment: go to the payment page
        if (online) {

            session.setAttribute("pendingOrderId", orderid);
            session.setAttribute("rzpOrderId", rzpOrderId);
            session.setAttribute("rzpKeyId", RazorpayService.keyId());
            session.setAttribute("payMethod", paymentMethod);
            session.setAttribute("rzpAmount", totalAmount.movePointRight(2)
                    .setScale(0, RoundingMode.HALF_UP).longValueExact());

            resp.sendRedirect("payment.jsp");
            return;
        }

        // Cash on delivery: finish now
        OrderUtil.sendConfirmation(user, cart, orderid, paymentMethod);

        session.setAttribute("orderId", orderid);
        session.removeAttribute("cart");
        session.removeAttribute("restaurantid");

        resp.sendRedirect("OrderConfirmationServlet");
    }
}
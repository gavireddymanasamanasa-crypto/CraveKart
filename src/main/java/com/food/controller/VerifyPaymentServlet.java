
package com.food.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;

import com.tap.daoimp.OrderTableDAOImp;
import com.tap.model.Cart;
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

@WebServlet("/VerifyPaymentServlet")
public class VerifyPaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect("login.html");
            return;
        }

        User user = (User) session.getAttribute("user");
        Cart cart = (Cart) session.getAttribute("cart");

        Integer orderId =
                (Integer) session.getAttribute("pendingOrderId");

        String sessionRzpOrderId =
                (String) session.getAttribute("rzpOrderId");

        String paymentId =
                req.getParameter("razorpay_payment_id");

        String receivedOrderId =
                req.getParameter("razorpay_order_id");

        String signature =
                req.getParameter("razorpay_signature");

        // 1. Check required information
        if (user == null || cart == null || orderId == null
                || sessionRzpOrderId == null
                || paymentId == null || receivedOrderId == null
                || signature == null
                || paymentId.isBlank()
                || receivedOrderId.isBlank()
                || signature.isBlank()) {

            resp.sendRedirect("checkout.jsp?error=payment");
            return;
        }

        // 2. Confirm Razorpay order ID matches the session
        if (!sessionRzpOrderId.equals(receivedOrderId)) {

            resp.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid payment order"
            );
            return;
        }

        try {

            // 3. Verify Razorpay signature
            boolean signatureValid =
                    RazorpayService.verifySignature(
                            receivedOrderId,
                            paymentId,
                            signature
                    );

            if (!signatureValid) {

                resp.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Payment signature verification failed"
                );
                return;
            }

            OrderTableDAOImp orderDAO =
                    new OrderTableDAOImp();

            // 4. Fetch our database order
            OrderTable order =
                    orderDAO.getOrderTable(orderId);

            if (order == null
                    || order.getUserid() != user.getUserId()
                    || !"PENDING_PAYMENT".equals(order.getStatus())) {

                resp.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid or already processed order"
                );
                return;
            }

            // 5. Calculate expected amount in paise
            BigDecimal expectedAmount =
                    new BigDecimal(order.getTotalamount().toString());

            long expectedPaise = expectedAmount
                    .movePointRight(2)
                    .setScale(0, RoundingMode.HALF_UP)
                    .longValueExact();

            // 6. Verify actual payment directly with Razorpay
            boolean paymentVerified =
                    RazorpayService.verifyPaymentDetails(
                            paymentId,
                            receivedOrderId,
                            expectedPaise
                    );

            if (!paymentVerified) {

                resp.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Payment amount or status verification failed"
                );
                return;
            }

            // 7. Update order only after successful verification
            order.setStatus("PLACED");

            orderDAO.updateOrderTable(order);

            // 8. Send order confirmation email
            String paymentMethod =
                    (String) session.getAttribute("payMethod");

            OrderUtil.sendConfirmation(
                    user,
                    cart,
                    orderId,
                    paymentMethod
            );

            // 9. Store final order ID
            session.setAttribute("orderId", orderId);

            // 10. Clear cart and pending payment information
            session.removeAttribute("cart");
            session.removeAttribute("restaurantid");
            session.removeAttribute("pendingOrderId");
            session.removeAttribute("rzpOrderId");
            session.removeAttribute("rzpKeyId");
            session.removeAttribute("rzpAmount");
            session.removeAttribute("payMethod");

            // 11. Redirect to payment success page
            resp.sendRedirect("paymentSuccess.jsp");

        } catch (Exception e) {

            e.printStackTrace();

            resp.sendRedirect("checkout.jsp?error=payment");
        }
    }
}

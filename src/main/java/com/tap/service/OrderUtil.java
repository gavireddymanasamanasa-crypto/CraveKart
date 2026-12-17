package com.tap.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Map;

import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.User;

public class OrderUtil {

    public static final BigDecimal DELIVERY_FEE = new BigDecimal("40.00");
    private static final BigDecimal TAX_RATE = new BigDecimal("0.025");

    private static final Map<String, String> METHODS = Map.of(
            "COD", "Cash on Delivery",
            "GOOGLE_PAY", "Google Pay",
            "PHONEPE", "PhonePe",
            "UPI", "UPI",
            "CARD", "Credit / Debit Card");

    public static boolean isValidMethod(String method) {
        return method != null && METHODS.containsKey(method);
    }

    public static String label(String method) {
        return METHODS.getOrDefault(method, method);
    }

    public static BigDecimal subtotal(Cart cart) {
        BigDecimal subtotal = BigDecimal.ZERO;

        for (CartItem item : cart.getItems().values()) {
            subtotal = subtotal.add(BigDecimal.valueOf(
                    item.getPrice() * item.getQuantity()));
        }
        return subtotal;
    }

    public static BigDecimal tax(BigDecimal subtotal) {
        return subtotal.multiply(TAX_RATE).setScale(2, RoundingMode.HALF_UP);
    }

    // Same amount that checkout.jsp shows as Grand Total
    public static BigDecimal grandTotal(Cart cart) {
        BigDecimal subtotal = subtotal(cart);
        BigDecimal tax = tax(subtotal);

        return subtotal.add(DELIVERY_FEE).add(tax).add(tax)
                .setScale(2, RoundingMode.HALF_UP);
    }

    public static void sendConfirmation(User user, Cart cart,
                                        int orderid, String method) {
        try {
            BigDecimal subtotal = subtotal(cart);
            BigDecimal tax = tax(subtotal);
            BigDecimal total = grandTotal(cart);

            StringBuilder html = new StringBuilder();

            html.append("<html><body>");
            html.append("<h2>Thank you for ordering from CraveKart!</h2>");
            html.append("<p>Hello ").append(user.getName()).append(",</p>");
            html.append("<p>Your order has been placed successfully.</p>");
            html.append("<h3>Order Details</h3>");
            html.append("<p><b>Order ID:</b> ").append(orderid).append("</p>");
            html.append("<p><b>Payment Method:</b> ")
                .append(label(method)).append("</p>");

            html.append("<table border='1' cellpadding='10' cellspacing='0'>");
            html.append("<tr><th>Food Item</th><th>Price</th>"
                    + "<th>Quantity</th><th>Total</th></tr>");

            for (CartItem item : cart.getItems().values()) {
                BigDecimal price = BigDecimal.valueOf(item.getPrice());
                BigDecimal itemTotal = price.multiply(
                        BigDecimal.valueOf(item.getQuantity()));

                html.append("<tr><td>").append(item.getItemname()).append("</td>")
                    .append("<td>₹").append(price).append("</td>")
                    .append("<td>").append(item.getQuantity()).append("</td>")
                    .append("<td>₹").append(itemTotal).append("</td></tr>");
            }

            html.append("</table>");

            html.append("<p>Item total: ₹").append(subtotal)
                .append("<br>CGST: ₹").append(tax)
                .append("<br>SGST: ₹").append(tax)
                .append("<br>Delivery fee: ₹").append(DELIVERY_FEE)
                .append("</p>");

            html.append("<h3>Total Amount: ₹").append(total).append("</h3>");
            html.append("<p>Thank you for choosing CraveKart!</p>");
            html.append("</body></html>");

            new EmailService().sendEmail(
                    user.getEmail(),
                    "CraveKart - Order Confirmation #" + orderid,
                    html.toString());

        } catch (Exception e) {
            System.out.println("Order email could not be sent.");
            e.printStackTrace();
        }
    }
}
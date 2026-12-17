
package com.tap.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Base64;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

public class RazorpayService {

    private static final HttpClient CLIENT = HttpClient.newHttpClient();

    public static String keyId() {
        return System.getenv("RAZORPAY_KEY_ID");
    }

    private static String keySecret() {
        return System.getenv("RAZORPAY_KEY_SECRET");
    }

    public static boolean isConfigured() {
        String id = keyId();
        String secret = keySecret();

        return id != null && !id.isBlank()
                && secret != null && !secret.isBlank();
    }

    // Creates a Razorpay order
    public static String createOrder(BigDecimal amountRupees, String receipt)
            throws Exception {

        if (!isConfigured()) {
            throw new IllegalStateException("Razorpay is not configured.");
        }

        long paise = amountRupees.movePointRight(2)
                .setScale(0, RoundingMode.HALF_UP)
                .longValueExact();

        String body = "{\"amount\":" + paise
                + ",\"currency\":\"INR\",\"receipt\":\"" + receipt + "\"}";

        HttpRequest request = HttpRequest.newBuilder(
                URI.create("https://api.razorpay.com/v1/orders"))
                .header("Authorization", basicAuth())
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(body))
                .build();

        HttpResponse<String> response = CLIENT.send(
                request, HttpResponse.BodyHandlers.ofString());

        if (response.statusCode() != 200) {
            throw new RuntimeException(
                    "Razorpay order error: " + response.body());
        }

        String orderId = extractString(response.body(), "id");

        if (orderId == null || !orderId.startsWith("order_")) {
            throw new RuntimeException("Razorpay order ID missing.");
        }

        return orderId;
    }

    // Verifies Razorpay payment signature
    public static boolean verifySignature(
            String orderId, String paymentId, String signature) {

        try {
            if (!isConfigured() || orderId == null
                    || paymentId == null || signature == null) {
                return false;
            }

            Mac mac = Mac.getInstance("HmacSHA256");

            mac.init(new SecretKeySpec(
                    keySecret().getBytes(StandardCharsets.UTF_8),
                    "HmacSHA256"));

            byte[] hash = mac.doFinal(
                    (orderId + "|" + paymentId)
                            .getBytes(StandardCharsets.UTF_8));

            StringBuilder hex = new StringBuilder();

            for (byte b : hash) {
                hex.append(String.format("%02x", b));
            }

            return MessageDigest.isEqual(
                    hex.toString().getBytes(StandardCharsets.UTF_8),
                    signature.getBytes(StandardCharsets.UTF_8));

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Fetches payment details directly from Razorpay
    // Checks order ID, amount, currency and captured status
    public static boolean verifyPaymentDetails(
            String paymentId,
            String expectedOrderId,
            long expectedAmountPaise) {

        try {
            if (!isConfigured() || paymentId == null
                    || expectedOrderId == null) {
                return false;
            }

            HttpRequest request = HttpRequest.newBuilder(
                    URI.create(
                            "https://api.razorpay.com/v1/payments/" + paymentId))
                    .header("Authorization", basicAuth())
                    .GET()
                    .build();

            HttpResponse<String> response = CLIENT.send(
                    request, HttpResponse.BodyHandlers.ofString());

            if (response.statusCode() != 200) {
                System.out.println("Razorpay payment fetch failed: "
                        + response.body());
                return false;
            }

            String responseBody = response.body();

            String actualOrderId =
                    extractString(responseBody, "order_id");

            String currency =
                    extractString(responseBody, "currency");

            String status =
                    extractString(responseBody, "status");

            Long actualAmount =
                    extractLong(responseBody, "amount");

            return expectedOrderId.equals(actualOrderId)
                    && "INR".equals(currency)
                    && "captured".equals(status)
                    && actualAmount != null
                    && actualAmount == expectedAmountPaise;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Creates Basic Authentication header
    private static String basicAuth() {

        String credentials = keyId() + ":" + keySecret();

        return "Basic " + Base64.getEncoder().encodeToString(
                credentials.getBytes(StandardCharsets.UTF_8));
    }

    // Extracts a string field from Razorpay JSON response
    private static String extractString(String json, String field) {

        Pattern pattern = Pattern.compile(
                "\"" + Pattern.quote(field)
                + "\"\\s*:\\s*\"([^\"]*)\"");

        Matcher matcher = pattern.matcher(json);

        return matcher.find() ? matcher.group(1) : null;
    }

    // Extracts a numeric field from Razorpay JSON response
    private static Long extractLong(String json, String field) {

        Pattern pattern = Pattern.compile(
                "\"" + Pattern.quote(field)
                + "\"\\s*:\\s*(\\d+)");

        Matcher matcher = pattern.matcher(json);

        if (matcher.find()) {
            return Long.parseLong(matcher.group(1));
        }

        return null;
    }
}

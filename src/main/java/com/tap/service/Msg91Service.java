package com.tap.service;

import java.io.InputStream;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import java.time.Duration;
import java.util.Map;
import java.util.Properties;
import java.util.concurrent.ConcurrentHashMap;

public class Msg91Service {

    private static final HttpClient CLIENT = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(20))
            .build();

    // Optional settings file (only needed for real MSG91 SMS)
    private static final Properties CONFIG = new Properties();

    static {
        try (InputStream in = Msg91Service.class
                .getClassLoader()
                .getResourceAsStream("msg91.properties")) {

            if (in != null) {
                CONFIG.load(in);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ---------- DEMO MODE (used when MSG91 is not set up) ----------

    private static final SecureRandom RANDOM = new SecureRandom();

    private static class DemoOtp {
        final String otp;
        final long expiry;
        int attempts = 0;

        DemoOtp(String otp, long expiry) {
            this.otp = otp;
            this.expiry = expiry;
        }
    }

    private static final Map<String, DemoOtp> DEMO = new ConcurrentHashMap<>();

    private static String encode(String value) {
        return URLEncoder.encode(value, StandardCharsets.UTF_8);
    }

    // Returns null when the setting is missing
    private static String findSetting(String name) {

        String value = System.getenv(name);

        if (value == null || value.isBlank()) {
            value = CONFIG.getProperty(name);
        }

        if (value == null || value.isBlank()) {
            return null;
        }

        return value.trim();
    }

    private static boolean isConfigured() {
        return findSetting("MSG91_AUTHKEY") != null
                && findSetting("MSG91_TEMPLATE_ID") != null;
    }

    private static String getMobile(String phone) {

        if (phone == null || !phone.matches("[0-9]{10}")) {
            throw new IllegalArgumentException(
                    "Invalid 10-digit mobile number.");
        }

        return "91" + phone;
    }

    private static boolean isSuccess(String responseBody) {

        return responseBody != null
                && responseBody.matches(
                    "(?is).*\"type\"\\s*:\\s*\"success\".*");
    }

    // ---------- SEND OTP ----------

    public static boolean sendOtp(String phone) throws Exception {

        if (!isConfigured()) {
            return sendDemoOtp(phone);
        }

        String authKey = findSetting("MSG91_AUTHKEY");
        String templateId = findSetting("MSG91_TEMPLATE_ID");
        String mobile = getMobile(phone);

        String url = "https://control.msg91.com/api/v5/otp"
                + "?template_id=" + encode(templateId)
                + "&mobile=" + encode(mobile)
                + "&otp_length=6"
                + "&otp_expiry=5";

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(url))
                .timeout(Duration.ofSeconds(30))
                .header("authkey", authKey)
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString("{}"))
                .build();

        HttpResponse<String> response = CLIENT.send(
                request,
                HttpResponse.BodyHandlers.ofString());

        System.out.println("========== MSG91 SEND OTP ==========");
        System.out.println("HTTP Status: " + response.statusCode());
        System.out.println("Response: " + response.body());
        System.out.println("====================================");

        return response.statusCode() == 200
                && isSuccess(response.body());
    }

    private static boolean sendDemoOtp(String phone) {

        getMobile(phone);   // checks that it is a 10-digit number

        String otp = String.format("%06d", RANDOM.nextInt(1_000_000));

        DEMO.put(phone, new DemoOtp(otp,
                System.currentTimeMillis() + 5 * 60 * 1000));

        System.out.println("======== DEMO OTP (MSG91 not set up) ========");
        System.out.println("OTP for " + phone + " is: " + otp);
        System.out.println("=============================================");

        return true;
    }

    // ---------- VERIFY OTP ----------

    public static boolean verifyOtp(String phone, String otp)
            throws Exception {

        if (!isConfigured()) {
            return verifyDemoOtp(phone, otp);
        }

        String authKey = findSetting("MSG91_AUTHKEY");
        String mobile = getMobile(phone);

        if (otp == null || !otp.matches("[0-9]{6}")) {
            return false;
        }

        String url = "https://control.msg91.com/api/v5/otp/verify"
                + "?otp=" + encode(otp)
                + "&mobile=" + encode(mobile);

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(url))
                .timeout(Duration.ofSeconds(30))
                .header("authkey", authKey)
                .GET()
                .build();

        HttpResponse<String> response = CLIENT.send(
                request,
                HttpResponse.BodyHandlers.ofString());

        System.out.println("========== MSG91 VERIFY OTP ==========");
        System.out.println("HTTP Status: " + response.statusCode());
        System.out.println("Response: " + response.body());
        System.out.println("======================================");

        return response.statusCode() == 200
                && isSuccess(response.body());
    }

    private static boolean verifyDemoOtp(String phone, String otp) {

        DemoOtp saved = DEMO.get(phone);

        if (saved == null || otp == null) {
            return false;
        }

        // expired, or 3 wrong tries already
        if (System.currentTimeMillis() > saved.expiry || saved.attempts >= 3) {
            DEMO.remove(phone);
            return false;
        }

        if (saved.otp.equals(otp.trim())) {
            DEMO.remove(phone);
            return true;
        }

        saved.attempts++;
        return false;
    }

    // ---------- DEMO MODE ONLY: lets the login page show the OTP ----------

    public static String getDemoOtp(String phone) {

        if (isConfigured()) {
            return null;   // real MSG91 is set up, never reveal the OTP
        }

        DemoOtp saved = DEMO.get(phone);

        if (saved == null || System.currentTimeMillis() > saved.expiry) {
            return null;
        }

        return saved.otp;
    }
}
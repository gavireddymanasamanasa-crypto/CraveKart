package com.food.controller;

import java.io.IOException;
import java.security.SecureRandom;
import java.util.Properties;

import com.tap.daoimp.UserDAOImp;
import com.tap.model.User;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/sendEmailOtp")
public class SendEmailOtpServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final SecureRandom random = new SecureRandom();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");

        if (email == null || email.trim().isEmpty()) {
            response.getWriter().write("INVALID_EMAIL");
            return;
        }

        email = email.trim().toLowerCase();

        try {
            // 1. Check whether the email exists
            UserDAOImp userDAO = new UserDAOImp();
            User user = userDAO.getUserByEmail(email);

            if (user == null) {
                response.getWriter().write("EMAIL_NOT_REGISTERED");
                return;
            }

            // Allow customer login only
            String role = user.getRole();

            if (role == null ||
                !(role.equalsIgnoreCase("CUSTOMER")
                  || role.equalsIgnoreCase("USER"))) {

                response.getWriter().write("INVALID_ROLE");
                return;
            }

            HttpSession httpSession = request.getSession();

            // 2. Prevent repeated OTP requests within 30 seconds
            Long lastSent = (Long) httpSession.getAttribute("emailOtpLastSent");

            if (lastSent != null &&
                System.currentTimeMillis() - lastSent < 30000) {

                response.getWriter().write("PLEASE_WAIT");
                return;
            }

            // 3. Generate six-digit OTP
            String otp = String.format("%06d", random.nextInt(1000000));

            // 4. Read Gmail configuration
            String senderEmail = System.getenv("CRAVEKART_EMAIL");
            String appPassword = System.getenv("CRAVEKART_APP_PASSWORD");

            if (senderEmail == null || appPassword == null ||
                senderEmail.isBlank() || appPassword.isBlank()) {

                response.getWriter().write("EMAIL_CONFIGURATION_ERROR");
                return;
            }

            // 5. Gmail SMTP configuration
            Properties properties = new Properties();

            properties.put("mail.smtp.host", "smtp.gmail.com");
            properties.put("mail.smtp.port", "587");
            properties.put("mail.smtp.auth", "true");
            properties.put("mail.smtp.starttls.enable", "true");

            Session mailSession = Session.getInstance(
                properties,
                new Authenticator() {
                    @Override
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(
                            senderEmail, appPassword
                        );
                    }
                }
            );

            // 6. Create and send email
            Message message = new MimeMessage(mailSession);

            message.setFrom(new InternetAddress(senderEmail));
            message.setRecipients(
                Message.RecipientType.TO,
                InternetAddress.parse(email)
            );

            message.setSubject("CraveKart - Email Login OTP");

            message.setText(
                "Hello " + user.getName() + ",\n\n" +
                "Your CraveKart login OTP is: " + otp + "\n\n" +
                "This OTP is valid for 5 minutes.\n" +
                "Please do not share this OTP with anyone.\n\n" +
                "Thank you,\nCraveKart Team"
            );

            Transport.send(message);

            // 7. Store OTP in session after successful sending
            httpSession.setAttribute("emailOtpEmail", email);
            httpSession.setAttribute("emailOtpCode", otp);
            httpSession.setAttribute(
                "emailOtpExpiry",
                System.currentTimeMillis() + (5 * 60 * 1000)
            );
            httpSession.setAttribute("emailOtpAttempts", 0);
            httpSession.setAttribute(
                "emailOtpLastSent",
                System.currentTimeMillis()
            );

            response.getWriter().write("OTP_SENT");

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().write("OTP_SEND_FAILED");
        }
    }
}
package com.food.controller;

import java.io.IOException;

import com.tap.daoimp.UserDAOImp;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/verifyEmailOtp")
public class VerifyEmailOtpServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.html?error=sessionExpired");
            return;
        }

        // Get OTP entered by the customer
        String enteredOtp = request.getParameter("otp");

        // Get OTP details stored in the session
        String storedOtp = (String) session.getAttribute("emailOtpCode");
        String email = (String) session.getAttribute("emailOtpEmail");

        Long expiry = (Long) session.getAttribute("emailOtpExpiry");

        Integer attempts =
            (Integer) session.getAttribute("emailOtpAttempts");

        if (attempts == null) {
            attempts = 0;
        }

        // Check whether OTP details exist
        if (storedOtp == null || email == null || expiry == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.html?error=otpNotFound");
            return;
        }

        // Check OTP expiration
        if (System.currentTimeMillis() > expiry) {

            clearOtpSession(session);

            response.sendRedirect(
                request.getContextPath() + "/login.html?error=otpExpired");
            return;
        }

        // Limit incorrect attempts
        if (attempts >= 5) {

            clearOtpSession(session);

            response.sendRedirect(
                request.getContextPath() + "/login.html?error=tooManyAttempts");
            return;
        }

        // Validate entered OTP
        if (enteredOtp == null ||
            !enteredOtp.matches("\\d{6}") ||
            !enteredOtp.equals(storedOtp)) {

            attempts++;

            session.setAttribute("emailOtpAttempts", attempts);

            // Changed line
            response.sendRedirect(
                request.getContextPath() + "/login.html?error=emailOtpInvalid");
            return;
        }

        // Get customer details from database
        UserDAOImp userDAO = new UserDAOImp();

        User user = userDAO.getUserByEmail(email);

        if (user == null ||
            user.getRole() == null ||
            !(user.getRole().equalsIgnoreCase("CUSTOMER") ||
              user.getRole().equalsIgnoreCase("USER"))) {

            clearOtpSession(session);

            response.sendRedirect(
                request.getContextPath() + "/login.html?error=invalidUser");
            return;
        }

        // Clear OTP details
        clearOtpSession(session);

        // Prevent session fixation
        request.changeSessionId();

        // Store logged-in user
        session.setAttribute("user", user);

        // Redirect to restaurant page
        response.sendRedirect(
            request.getContextPath() + "/callRestaurantServlet");
    }

    private void clearOtpSession(HttpSession session) {

        session.removeAttribute("emailOtpCode");
        session.removeAttribute("emailOtpEmail");
        session.removeAttribute("emailOtpExpiry");
        session.removeAttribute("emailOtpAttempts");
        session.removeAttribute("emailOtpLastSent");
    }
}
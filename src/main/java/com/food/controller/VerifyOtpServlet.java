package com.food.controller;

import java.io.IOException;

import com.tap.daoimp.UserDAOImp;
import com.tap.model.User;
import com.tap.service.Msg91Service;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/verifyOtp")
public class VerifyOtpServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        String otp = req.getParameter("otp");
        HttpSession session = req.getSession(false);

        if (session == null || otp == null
                || !otp.matches("[0-9]{4,9}")) {
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return;
        }

        String phone = (String) session.getAttribute("otpPhone");
        Integer userId = (Integer) session.getAttribute("otpUserId");

        if (phone == null || userId == null) {
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return;
        }

        try {
            boolean valid = Msg91Service.verifyOtp(phone, otp);

            if (!valid) {
                resp.sendRedirect(
                        req.getContextPath()
                        + "/login.html?error=invalidOtp"
                );
                return;
            }

            UserDAOImp dao = new UserDAOImp();
            User user = dao.getUser(userId);

            if (user == null
                    || !phone.equals(user.getPhone())) {
                session.invalidate();
                resp.sendRedirect(req.getContextPath() + "/login.html");
                return;
            }

            session.removeAttribute("otpPhone");
            session.removeAttribute("otpUserId");
            req.changeSessionId();
            session.setAttribute("user", user);

            // Super Admin goes to the dashboard, everyone else to the home page
            if ("SUPER_ADMIN".equalsIgnoreCase(user.getRole())) {

                resp.sendRedirect(
                        req.getContextPath() + "/super-admin"
                );

            } else {

                resp.sendRedirect(
                        req.getContextPath() + "/callRestaurantServlet"
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(
                    req.getContextPath()
                    + "/login.html?error=otpService"
            );
        }
    }
}
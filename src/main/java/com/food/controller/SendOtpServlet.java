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

@WebServlet("/sendOtp")
public class SendOtpServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain;charset=UTF-8");

        String phone = request.getParameter("phone");

        if (phone == null || !phone.matches("[0-9]{10}")) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("Enter a valid 10-digit mobile number.");
            return;
        }

        try {
            UserDAOImp dao = new UserDAOImp();

            User user = dao.getUserByPhone(phone);

            if (user == null) {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.getWriter().write("This phone number is not registered.");
                return;
            }

            boolean sent = Msg91Service.sendOtp(phone);

            if (sent) {
                HttpSession session = request.getSession();

                session.setAttribute("otpPhone", phone);
                session.setAttribute("otpUserId", user.getUserId());

                // DEMO MODE: send the OTP to the login page so it shows at the top
                String demoOtp = Msg91Service.getDemoOtp(phone);

                if (demoOtp != null) {
                    response.setHeader("X-Demo-OTP", demoOtp);
                    System.out.println("SendOtpServlet (NEW VERSION): OTP sent to the login page");
                }

                response.getWriter().write("OTP_SENT");

            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("Unable to send OTP. Please try again.");
            }

        } catch (Exception e) {
            e.printStackTrace();

            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("OTP service error. Please try again.");
        }
    }
}
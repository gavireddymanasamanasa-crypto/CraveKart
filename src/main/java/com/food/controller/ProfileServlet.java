
package com.food.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.tap.model.User;
import com.tap.utility.DbConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
        	response.sendRedirect(request.getContextPath() + "/login.html");
            return;
        }

        request.getRequestDispatcher("/profile.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String address = request.getParameter("address");

        if (name == null || email == null || address == null ||
            name.trim().isEmpty() || email.trim().isEmpty() ||
            address.trim().isEmpty()) {

            request.setAttribute("error", "Please fill in all fields.");
            request.getRequestDispatcher("/profile.jsp")
                   .forward(request, response);
            return;
        }

        String UPDATE_QUERY =
            "UPDATE users SET name=?, email=?, address=? WHERE id=?";

        try (Connection con = DbConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY)) {

            pstmt.setString(1, name.trim());
            pstmt.setString(2, email.trim());
            pstmt.setString(3, address.trim());
            pstmt.setInt(4, user.getUserId());

            int result = pstmt.executeUpdate();

            if (result > 0) {

                // Update the session user object
                user.setName(name.trim());
                user.setEmail(email.trim());
                user.setAddress(address.trim());

                session.setAttribute("user", user);

                response.sendRedirect(
                    request.getContextPath() + "/ProfileServlet?updated=success"
                );

            } else {
                request.setAttribute("error", "Profile update failed.");
                request.getRequestDispatcher("/profile.jsp")
                       .forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();

            request.setAttribute(
                "error",
                "Unable to update profile. Please check your email and try again."
            );

            request.getRequestDispatcher("/profile.jsp")
                   .forward(request, response);
        }
    }
}


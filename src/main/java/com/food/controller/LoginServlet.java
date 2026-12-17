package com.food.controller;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.daoimp.UserDAOImp;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Opening /login in the browser (GET) shows the login page
    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        resp.sendRedirect(req.getContextPath() + "/login.html");
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        if (username == null || password == null
                || username.isBlank() || password.isBlank()) {

            resp.sendRedirect(req.getContextPath()
                    + "/login.jsp?error=empty");
            return;
        }

        UserDAOImp dao = new UserDAOImp();
        User user = dao.getUserByEmail(username.trim());

        if (user == null) {
            resp.sendRedirect(req.getContextPath()
                    + "/login.jsp?error=invalid");
            return;
        }

        String dbPassword = user.getPassword();

        if (dbPassword == null
                || !BCrypt.checkpw(password, dbPassword)) {

            resp.sendRedirect(req.getContextPath()
                    + "/login.jsp?error=invalid");
            return;
        }

        HttpSession session = req.getSession();
        req.changeSessionId();
        session.setAttribute("user", user);

        String role = user.getRole();

        if ("SUPER_ADMIN".equalsIgnoreCase(role)) {

            resp.sendRedirect(req.getContextPath()
                    + "/super-admin");

        } else if ("ADMIN".equalsIgnoreCase(role)) {

            resp.sendRedirect(req.getContextPath()
                    + "/adminDashboard");

        } else if ("CUSTOMER".equalsIgnoreCase(role)
                || "USER".equalsIgnoreCase(role)) {

            resp.sendRedirect(req.getContextPath()
                    + "/callRestaurantServlet");

        } else {

            session.invalidate();

            resp.sendRedirect(req.getContextPath()
                    + "/login.jsp?error=role");
        }
    }
}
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

@WebServlet("/SingupServlet")
public class SingupServlet extends HttpServlet {

    // Set to true after you add the "Super Admin Code" box to the signup form
    private static final boolean REQUIRE_ADMIN_CODE = false;
    private static final String ADMIN_CODE = "CraveKart@Admin2026";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // DEBUG 1: what the form sent
        System.out.println("ROLE FROM FORM: " + req.getParameter("role"));

        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String address = req.getParameter("address");
        
        String role = req.getParameter("role");

        // Clean the role and allow only these values
        if (role == null) {
            role = "CUSTOMER";
        }

        role = role.trim().toUpperCase();

        if (!role.equals("CUSTOMER") && !role.equals("USER")
                && !role.equals("SUPER_ADMIN")) {
            role = "CUSTOMER";
        }

        // Optional secret code for Super Admin signup
        if (role.equals("SUPER_ADMIN") && REQUIRE_ADMIN_CODE) {
            String code = req.getParameter("adminCode");

            if (!ADMIN_CODE.equals(code)) {
                resp.sendRedirect(req.getContextPath() + "/signup.jsp?error=code");
                return;
            }
        }

        String hashedPassword = BCrypt.hashpw(
                password,
                BCrypt.gensalt(12)
        );

        User user = new User(
                username,
                email,
                hashedPassword,
                address,
                role
        );

        UserDAOImp userdaoimp = new UserDAOImp();

        int i = userdaoimp.addUser(user);

        // DEBUG 2: what was saved
        System.out.println("ROLE SAVED: " + user.getRole() + " | rows added: " + i);

        if (i == 1) {

            HttpSession session = req.getSession();
            req.changeSessionId();
            session.setAttribute("user", user);

            // Send each role to its own page
            if (role.equals("SUPER_ADMIN")) {

                resp.sendRedirect(req.getContextPath() + "/super-admin");

            } else {

                resp.sendRedirect(req.getContextPath() + "/callRestaurantServlet");
            }

        } else {

            resp.sendRedirect(req.getContextPath() + "/signup.jsp?error=failed");
        }
    }
}
package com.food.controller;

import java.io.IOException;
import java.util.UUID;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.daoimp.UserDAOImp;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/settings")
public class AdminSettingsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        User admin = getAdmin(request);

        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/login.html");
            return;
        }

        HttpSession session = request.getSession();

        if (session.getAttribute("csrfToken") == null) {
            session.setAttribute("csrfToken", UUID.randomUUID().toString());
        }

        request.setAttribute("admin",
                new UserDAOImp().getUser(admin.getUserId()));

        request.getRequestDispatcher("/settings.jsp")
        .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        User admin = getAdmin(request);

        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/login.html");
            return;
        }

        String token = (String) request.getSession().getAttribute("csrfToken");

        if (token == null || !token.equals(request.getParameter("csrfToken"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        UserDAOImp dao = new UserDAOImp();
        User user = dao.getUser(admin.getUserId());

        String msg = "failed";

        if (user != null) {
            String action = request.getParameter("action");

            if ("profile".equals(action)) {
                msg = updateProfile(request, dao, user);
            } else if ("password".equals(action)) {
                msg = changePassword(request, dao, user);
            }
        }

        response.sendRedirect(
                request.getContextPath() + "/admin/settings?msg=" + msg);
    }

    private String updateProfile(HttpServletRequest request,
                                 UserDAOImp dao, User user) {

        String name = value(request, "name").trim();
        String email = value(request, "email").trim().toLowerCase();
        String phone = value(request, "phone").trim();

        if (name.isEmpty() || email.isEmpty()) {
            return "empty";
        }

        if (!phone.isEmpty() && !phone.matches("\\d{10}")) {
            return "phone";
        }

        User existing = dao.getUserByEmail(email);

        if (existing != null && existing.getUserId() != user.getUserId()) {
            return "emailTaken";
        }

        user.setName(name);
        user.setEmail(email);
        user.setPhone(phone);
        dao.updateUser(user);

        // Read again to confirm that the update worked
        User saved = dao.getUser(user.getUserId());

        if (saved == null || !name.equals(saved.getName())
                || !email.equalsIgnoreCase(saved.getEmail())) {
            return "failed";
        }

        request.getSession().setAttribute("user", saved);
        return "profileSaved";
    }

    private String changePassword(HttpServletRequest request,
                                  UserDAOImp dao, User user) {

        String current = value(request, "currentPassword");
        String newPassword = value(request, "newPassword");
        String confirm = value(request, "confirmPassword");

        String stored = user.getPassword();

        if (stored == null || !stored.startsWith("$2a$")
                || !BCrypt.checkpw(current, stored)) {
            return "wrongPassword";
        }

        if (newPassword.length() < 8) {
            return "short";
        }

        if (!newPassword.equals(confirm)) {
            return "mismatch";
        }

        String hashed = BCrypt.hashpw(newPassword, BCrypt.gensalt());

        user.setPassword(hashed);
        dao.updateUser(user);

        User saved = dao.getUser(user.getUserId());

        if (saved == null || !hashed.equals(saved.getPassword())) {
            return "failed";
        }

        request.getSession().setAttribute("user", saved);
        return "passwordSaved";
    }

    private User getAdmin(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null) {
            return null;
        }

        User user = (User) session.getAttribute("user");

        if (user == null || !"SUPER_ADMIN".equalsIgnoreCase(user.getRole())) {
            return null;
        }

        return user;
    }

    private String value(HttpServletRequest request, String name) {
        String v = request.getParameter(name);
        return v == null ? "" : v;
    }
}
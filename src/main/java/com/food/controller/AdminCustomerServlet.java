
package com.food.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.tap.daoimp.UserDAOImp;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/customers")
public class AdminCustomerServlet extends HttpServlet {

    private UserDAOImp userDAO;

    @Override
    public void init() {
        userDAO = new UserDAOImp();
    }

    private boolean isSuperAdmin(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null) {
            return false;
        }

        User loggedInUser = (User) session.getAttribute("user");

        return loggedInUser != null
                && loggedInUser.getRole() != null
                && "SUPER_ADMIN".equalsIgnoreCase(
                        loggedInUser.getRole().trim());
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!isSuperAdmin(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        List<User> allUsers = userDAO.getAllUser();
        List<User> customers = new ArrayList<>();

        if (allUsers != null) {
            for (User user : allUsers) {

                if (user.getRole() != null
                        && "CUSTOMER".equalsIgnoreCase(
                                user.getRole().trim())) {
                    customers.add(user);
                }
            }
        }

        request.setAttribute("customers", customers);

        request.getRequestDispatcher("/AdminCustomer.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!isSuperAdmin(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String action = request.getParameter("action");

        try {

            if ("edit".equals(action)) {

                int id = Integer.parseInt(
                        request.getParameter("userid"));

                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");

                if (name == null || name.trim().isEmpty()
                        || email == null || email.trim().isEmpty()) {
                    response.sendError(
                            HttpServletResponse.SC_BAD_REQUEST,
                            "Name and email are required.");
                    return;
                }

                User user = userDAO.getUser(id);

                if (user == null
                        || user.getRole() == null
                        || !"CUSTOMER".equalsIgnoreCase(
                                user.getRole().trim())) {
                    response.sendError(
                            HttpServletResponse.SC_NOT_FOUND);
                    return;
                }

                // Update only these three fields.
                // Password, role and address remain unchanged.
                user.setName(name.trim());
                user.setEmail(email.trim());
                user.setPhone(phone == null ? "" : phone.trim());

                userDAO.updateUser(user);

            } else if ("delete".equals(action)) {

                int id = Integer.parseInt(
                        request.getParameter("userid"));

                User user = userDAO.getUser(id);

                if (user == null
                        || user.getRole() == null
                        || !"CUSTOMER".equalsIgnoreCase(
                                user.getRole().trim())) {
                    response.sendError(
                            HttpServletResponse.SC_NOT_FOUND);
                    return;
                }

                userDAO.deleteUser(id);

            } else {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

        } catch (NumberFormatException e) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid customer ID.");
            return;
        }

        response.sendRedirect(
                request.getContextPath() + "/admin/customers");
    }
}

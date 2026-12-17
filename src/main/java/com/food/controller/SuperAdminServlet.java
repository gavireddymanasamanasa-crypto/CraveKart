
package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.tap.daoimp.RestaurantDAOImp;
import com.tap.model.Restaurant;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/super-admin")
public class SuperAdminServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private RestaurantDAOImp restaurantDAO;

    @Override
    public void init() throws ServletException {
        restaurantDAO = new RestaurantDAOImp();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Check whether user is logged in
        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        // Check SUPER_ADMIN role
        if (user.getRole() == null ||
            !user.getRole().equalsIgnoreCase("SUPER_ADMIN")) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "You are not authorized to access this page."
            );
            return;
        }

        try {
            // Fetch all restaurants
            List<Restaurant> allRestaurant =
                restaurantDAO.getAllRestaurant();

            request.setAttribute("allRestaurant", allRestaurant);

            // Open Super Admin JSP
            request.getRequestDispatcher(
            	    "/superadmin.jsp"
            	).forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Unable to load Super Admin Dashboard."
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Handle POST requests by redirecting to the dashboard.
        response.sendRedirect(
            request.getContextPath() + "/super-admin"
        );
    }
}

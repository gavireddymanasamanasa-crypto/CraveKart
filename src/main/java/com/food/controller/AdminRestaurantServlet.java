package com.food.controller;

import java.io.IOException;

import com.tap.daoimp.RestaurantDAOImp;
import com.tap.model.Restaurant;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet({
    "/admin/restaurant/add",
    "/admin/restaurant/view",
    "/admin/restaurant/edit",
    "/admin/restaurant/delete"
})
public class AdminRestaurantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private RestaurantDAOImp dao;

    @Override
    public void init() throws ServletException {
        dao = new RestaurantDAOImp();
    }

    // Only a logged-in SUPER_ADMIN may use these pages
    private boolean isSuperAdmin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return false;
        }

        if (user.getRole() == null || !user.getRole().equalsIgnoreCase("SUPER_ADMIN")) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "You are not authorized to access this page.");
            return false;
        }

        return true;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isSuperAdmin(req, resp)) {
            return;
        }

        String path = req.getServletPath();

        if (path.endsWith("/add")) {

            req.setAttribute("mode", "add");
            req.getRequestDispatcher("/restaurantForm.jsp").forward(req, resp);
            return;
        }

        int id;

        try {
            id = Integer.parseInt(req.getParameter("id"));
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/super-admin");
            return;
        }

        if (path.endsWith("/delete")) {

            dao.deleteRestaurant(id);
            resp.sendRedirect(req.getContextPath() + "/super-admin");
            return;
        }

        Restaurant restaurant = dao.getRestaurant(id);

        if (restaurant == null) {
            resp.sendRedirect(req.getContextPath() + "/super-admin");
            return;
        }

        req.setAttribute("restaurant", restaurant);

        if (path.endsWith("/edit")) {

            req.setAttribute("mode", "edit");
            req.getRequestDispatcher("/restaurantForm.jsp").forward(req, resp);

        } else {

            req.getRequestDispatcher("/restaurantView.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isSuperAdmin(req, resp)) {
            return;
        }

        req.setCharacterEncoding("UTF-8");

        String path = req.getServletPath();

        try {
            String name = req.getParameter("name").trim();
            String cuisineType = req.getParameter("cuisineType").trim();
            String address = req.getParameter("address").trim();
            double rating = Double.parseDouble(req.getParameter("rating"));
            int deliveryTime = Integer.parseInt(req.getParameter("deliveryTime"));
            String imagePath = req.getParameter("imagePath").trim();
            boolean isActive = "true".equals(req.getParameter("isActive"));

            if (path.endsWith("/edit")) {

                int id = Integer.parseInt(req.getParameter("id"));

                Restaurant restaurant = new Restaurant(
                        id, name, cuisineType, deliveryTime,
                        address, rating, isActive, imagePath);

                dao.updateRestaurant(restaurant);

            } else {

                // id is 0 here, because the database creates the real id
                Restaurant restaurant = new Restaurant(
                        0, name, cuisineType, deliveryTime,
                        address, rating, isActive, imagePath);

                dao.addRestaurant(restaurant);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect(req.getContextPath() + "/super-admin");
    }
}
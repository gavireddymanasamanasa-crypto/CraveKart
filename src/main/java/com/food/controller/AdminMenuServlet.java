package com.food.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.tap.daoimp.MenuDAOImp;
import com.tap.daoimp.RestaurantDAOImp;
import com.tap.model.Menu;
import com.tap.model.Restaurant;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet({
    "/admin/menu",
    "/admin/menu/add",
    "/admin/menu/edit",
    "/admin/menu/delete"
})
public class AdminMenuServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MenuDAOImp menuDAO;
    private RestaurantDAOImp restaurantDAO;

    @Override
    public void init() throws ServletException {
        menuDAO = new MenuDAOImp();
        restaurantDAO = new RestaurantDAOImp();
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

    private int toInt(String value, int fallback) {
        try {
            return Integer.parseInt(value);
        } catch (Exception e) {
            return fallback;
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isSuperAdmin(req, resp)) {
            return;
        }

        String path = req.getServletPath();
        String ctx = req.getContextPath();

        // ---------- LIST MENU ITEMS OF ONE RESTAURANT ----------
        if (path.equals("/admin/menu")) {

            List<Restaurant> restaurants = restaurantDAO.getAllRestaurant();

            int restaurantid = toInt(req.getParameter("restaurantid"), 0);

            // no restaurant chosen: open the first one
            if (restaurantid == 0 && restaurants != null && !restaurants.isEmpty()) {
                restaurantid = restaurants.get(0).getRestaurantid();
            }

            List<Menu> menuItems = new ArrayList<>();

            if (restaurantid > 0) {
            	List<Menu> found = menuDAO.getAllMenu(restaurantid);
                if (found != null) {
                    menuItems = found;
                }
            }

            req.setAttribute("restaurants", restaurants);
            req.setAttribute("selectedRestaurantId", restaurantid);
            req.setAttribute("menuItems", menuItems);

            req.getRequestDispatcher("/adminMenu.jsp").forward(req, resp);
            return;
        }

        // ---------- ADD FORM ----------
        if (path.endsWith("/add")) {

            req.setAttribute("mode", "add");
            req.setAttribute("restaurantid", toInt(req.getParameter("restaurantid"), 0));

            req.getRequestDispatcher("/menuForm.jsp").forward(req, resp);
            return;
        }

        // ---------- EDIT AND DELETE NEED AN ITEM ID ----------
        int id = toInt(req.getParameter("id"), 0);

        if (path.endsWith("/delete")) {

            int restaurantid = toInt(req.getParameter("restaurantid"), 0);

            if (id > 0) {
                menuDAO.deleteMenu(id);
            }

            resp.sendRedirect(ctx + "/admin/menu?restaurantid=" + restaurantid);
            return;
        }

        // edit
        Menu menu = (id > 0) ? menuDAO.getMenu(id) : null;

        if (menu == null) {
            resp.sendRedirect(ctx + "/admin/menu");
            return;
        }

        req.setAttribute("mode", "edit");
        req.setAttribute("menu", menu);
        req.setAttribute("restaurantid", menu.getRestaurantid());

        req.getRequestDispatcher("/menuForm.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isSuperAdmin(req, resp)) {
            return;
        }

        req.setCharacterEncoding("UTF-8");

        String path = req.getServletPath();
        int restaurantid = toInt(req.getParameter("restaurantid"), 0);

        try {
            String itemname = req.getParameter("itemname").trim();
            String description = req.getParameter("description").trim();
            double price = Double.parseDouble(req.getParameter("price"));
            String imagePath = req.getParameter("imagePath").trim();
            boolean isAvailable = "true".equals(req.getParameter("isAvailable"));

            if (path.endsWith("/edit")) {

                int menuid = toInt(req.getParameter("id"), 0);

                menuDAO.updateMenu(menuid, itemname, description,
                        price, isAvailable, imagePath);

            } else {

                menuDAO.addMenu(restaurantid, itemname, description,
                        price, isAvailable, imagePath);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect(req.getContextPath() + "/admin/menu?restaurantid=" + restaurantid);
    }
}

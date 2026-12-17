
package com.food.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.tap.model.User;
import com.tap.model.OrderTable;
import com.tap.model.OrderItem;
import com.tap.model.Menu;

import com.tap.daoimp.OrderTableDAOImp;
import com.tap.daoimp.OrderItemDAOImp;
import com.tap.daoimp.MenuDAOImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/OrderDetailsServlet")
public class OrderDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check whether the user is logged in
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return;
        }

        User user = (User) session.getAttribute("user");

        // Get selected order ID
        int orderid;

        try {
            orderid = Integer.parseInt(req.getParameter("orderid"));
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/OrdersServlet");
            return;
        }

        OrderTableDAOImp orderDAO = new OrderTableDAOImp();

        // Retrieve selected order
        OrderTable order = orderDAO.getOrderTable(orderid);

        // Make sure this order belongs to the logged-in user
        if (order == null || order.getUserid() != user.getUserId()) {
            resp.sendRedirect(req.getContextPath() + "/OrdersServlet");
            return;
        }

        // Retrieve all items in this order
        OrderItemDAOImp itemDAO = new OrderItemDAOImp();

        List<OrderItem> items =
                itemDAO.getOrderItemsByOrderId(orderid);

        // Retrieve menu information for every item
        MenuDAOImp menuDAO = new MenuDAOImp();

        List<Map<String, Object>> orderedItems = new ArrayList<>();

        for (OrderItem item : items) {

            Menu menu = menuDAO.getMenu(item.getMenuid());

            Map<String, Object> details = new HashMap<>();

            details.put("item", item);
            details.put("menu", menu);

            orderedItems.add(details);
        }

        req.setAttribute("order", order);
        req.setAttribute("orderedItems", orderedItems);

        req.getRequestDispatcher("/orderDetails.jsp")
           .forward(req, resp);
    }
}

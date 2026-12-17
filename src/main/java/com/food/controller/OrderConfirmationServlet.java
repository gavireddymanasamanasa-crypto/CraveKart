
package com.food.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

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

@WebServlet("/OrderConfirmationServlet")
public class OrderConfirmationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check session
        if (session == null) {
            resp.sendRedirect("login.html");
            return;
        }

        // Get order ID from session
        Integer orderid = (Integer) session.getAttribute("orderId");

        if (orderid == null) {
            resp.sendRedirect("callRestaurantServlet");
            return;
        }

        // DAO objects
        OrderTableDAOImp orderTableDAO = new OrderTableDAOImp();
        OrderItemDAOImp orderItemDAO = new OrderItemDAOImp();
        MenuDAOImp menuDAO = new MenuDAOImp();

        // Fetch order details
        OrderTable orderTable = orderTableDAO.getOrderTable(orderid);

        if (orderTable == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND,
                    "Order not found");
            return;
        }

        // Fetch order items
        List<OrderItem> orderItems =
                orderItemDAO.getOrderItemsByOrderId(orderid);

        // Store food details along with order item details
        List<Map<String, Object>> orderedItems = new ArrayList<>();

        for (OrderItem orderItem : orderItems) {

            Menu menu = menuDAO.getMenu(orderItem.getMenuid());

            if (menu != null) {

                Map<String, Object> itemDetails = new HashMap<>();

                itemDetails.put("orderItem", orderItem);
                itemDetails.put("menu", menu);

                orderedItems.add(itemDetails);
            }
        }

        // Send details to JSP
        req.setAttribute("orderTable", orderTable);
        req.setAttribute("orderedItems", orderedItems);

        // Forward to JSP
        req.getRequestDispatcher("/orderConfirmation.jsp")
           .forward(req, resp);
    }
}


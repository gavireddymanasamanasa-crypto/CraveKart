
package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.tap.model.User;
import com.tap.model.OrderTable;
import com.tap.daoimp.OrderTableDAOImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/OrdersServlet")
public class OrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check login
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return;
        }

        // Get logged-in user
        User user = (User) session.getAttribute("user");

        int userid = user.getUserId();

        // Fetch orders belonging to this user
        OrderTableDAOImp orderDAO = new OrderTableDAOImp();

        List<OrderTable> orders =
                orderDAO.getOrdersByUserId(userid);

        req.setAttribute("orders", orders);

        // Open orders page
        req.getRequestDispatcher("/orders.jsp").forward(req, resp);
    }
}


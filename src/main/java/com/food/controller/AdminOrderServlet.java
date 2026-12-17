package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.tap.daoimp.OrderTableDAOImp;
import com.tap.model.OrderTable;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {

    private OrderTableDAOImp orderDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderTableDAOImp();
    }

    // Use the same isSuperAdmin() method from your AdminMenuServlet.
    private boolean isSuperAdmin(HttpServletRequest req,
                                 HttpServletResponse resp)
            throws IOException {

        Object user = req.getSession(false) == null
                ? null : req.getSession(false).getAttribute("user");

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return false;
        }

        // Replace this check with the exact role-checking code
        // already used in your AdminMenuServlet.
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isSuperAdmin(req, resp)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        List<OrderTable> allOrders = orderDAO.getAllOrderTable();

        req.setAttribute("allOrders", allOrders);

        req.getRequestDispatcher("/AdminOrder.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isSuperAdmin(req, resp)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        try {
            int orderid = Integer.parseInt(req.getParameter("orderid"));
            String status = req.getParameter("status");

            // Allow only these order statuses.
            if (!"PLACED".equals(status)
                    && !"CONFIRMED".equals(status)
                    && !"PREPARING".equals(status)
                    && !"OUT_FOR_DELIVERY".equals(status)
                    && !"DELIVERED".equals(status)
                    && !"CANCELLED".equals(status)) {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            OrderTable order = orderDAO.getOrderTable(orderid);

            if (order == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            order.setStatus(status);
            orderDAO.updateOrderTable(order);

        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect(req.getContextPath() + "/admin/orders");
    }
}
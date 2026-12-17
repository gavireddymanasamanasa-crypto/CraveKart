
package com.food.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.model.User;
import com.tap.utility.DbConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/reports")
public class ReportsServlet extends HttpServlet {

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

    private String toJson(List<String> values) {

        StringBuilder json = new StringBuilder("[");

        for (int i = 0; i < values.size(); i++) {

            if (i > 0) {
                json.append(",");
            }

            String value = values.get(i);

            if (value == null) {
                value = "";
            }

            json.append("\"")
                .append(value
                    .replace("\\", "\\\\")
                    .replace("\"", "\\\""))
                .append("\"");
        }

        json.append("]");

        return json.toString();
    }

    private String numbersToJson(List<Double> values) {

        StringBuilder json = new StringBuilder("[");

        for (int i = 0; i < values.size(); i++) {

            if (i > 0) {
                json.append(",");
            }

            json.append(values.get(i));
        }

        json.append("]");

        return json.toString();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (!isSuperAdmin(request)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        BigDecimal totalRevenue = BigDecimal.ZERO;

        int totalOrders = 0;
        int totalCustomers = 0;
        int totalRestaurants = 0;
        int totalRestaurantAdmins = 0;

        List<String> monthLabels = new ArrayList<>();
        List<Double> monthlyRevenue = new ArrayList<>();

        List<String> statusLabels = new ArrayList<>();
        List<Double> statusValues = new ArrayList<>();

        List<String> restaurantLabels = new ArrayList<>();
        List<Double> restaurantOrders = new ArrayList<>();

        String revenueSql =
                "SELECT COALESCE(SUM(CASE " +
                "WHEN UPPER(TRIM(status)) <> 'CANCELLED' " +
                "THEN totalamount ELSE 0 END), 0) AS revenue " +
                "FROM ordertable";

        String orderSql =
                "SELECT COUNT(*) AS total FROM ordertable";

        String customerSql =
                "SELECT COUNT(*) AS total FROM users " +
                "WHERE UPPER(TRIM(role)) = 'CUSTOMER'";

        String adminSql =
                "SELECT COUNT(*) AS total FROM users " +
                "WHERE UPPER(TRIM(role)) = 'ADMIN'";

        String restaurantSql =
                "SELECT COUNT(*) AS total FROM restaurant";

        String monthlySql =
                "SELECT DATE_FORMAT(MIN(orderdate), '%b %Y') AS month_name, " +
                "COALESCE(SUM(CASE " +
                "WHEN UPPER(TRIM(status)) <> 'CANCELLED' " +
                "THEN totalamount ELSE 0 END), 0) AS revenue " +
                "FROM ordertable " +
                "WHERE orderdate >= DATE_SUB(CURDATE(), INTERVAL 5 MONTH) " +
                "GROUP BY YEAR(orderdate), MONTH(orderdate) " +
                "ORDER BY YEAR(orderdate), MONTH(orderdate)";

        String statusSql =
                "SELECT UPPER(TRIM(status)) AS order_status, " +
                "COUNT(*) AS total " +
                "FROM ordertable " +
                "GROUP BY UPPER(TRIM(status))";

        String restaurantPerformanceSql =
                "SELECT r.name, COUNT(o.orderid) AS total_orders " +
                "FROM restaurant r " +
                "LEFT JOIN ordertable o " +
                "ON r.restaurantid = o.restaurantid " +
                "GROUP BY r.restaurantid, r.name " +
                "ORDER BY total_orders DESC LIMIT 5";

        String currentQuery = "Database Connection";

        try (Connection con = DbConnection.getConnection()) {

            if (con == null) {
                throw new SQLException(
                        "Database connection returned NULL.");
            }

            System.out.println(
                    "Reports: Database connection successful!");

            // 1. Total Revenue
            currentQuery = "Total Revenue";

            try (PreparedStatement ps = con.prepareStatement(revenueSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalRevenue = rs.getBigDecimal("revenue");

                    if (totalRevenue == null) {
                        totalRevenue = BigDecimal.ZERO;
                    }
                }
            }

            // 2. Total Orders
            currentQuery = "Total Orders";

            try (PreparedStatement ps = con.prepareStatement(orderSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalOrders = rs.getInt("total");
                }
            }

            // 3. Total Customers
            currentQuery = "Total Customers";

            try (PreparedStatement ps = con.prepareStatement(customerSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalCustomers = rs.getInt("total");
                }
            }

            // 4. Total Restaurant Admins
            currentQuery = "Total Restaurant Admins";

            try (PreparedStatement ps = con.prepareStatement(adminSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalRestaurantAdmins = rs.getInt("total");
                }
            }

            // 5. Total Restaurants
            currentQuery = "Total Restaurants";

            try (PreparedStatement ps = con.prepareStatement(restaurantSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalRestaurants = rs.getInt("total");
                }
            }

            // 6. Monthly Revenue
            currentQuery = "Monthly Revenue";

            try (PreparedStatement ps = con.prepareStatement(monthlySql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    monthLabels.add(rs.getString("month_name"));

                    BigDecimal revenue = rs.getBigDecimal("revenue");

                    monthlyRevenue.add(
                            revenue == null ? 0.0 : revenue.doubleValue());
                }
            }

            // 7. Order Status Statistics
            currentQuery = "Order Status Statistics";

            try (PreparedStatement ps = con.prepareStatement(statusSql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    String status = rs.getString("order_status");

                    statusLabels.add(
                            status == null ? "UNKNOWN" : status);

                    statusValues.add(
                            (double) rs.getInt("total"));
                }
            }

            // 8. Top 5 Restaurants
            currentQuery = "Top 5 Restaurants";

            try (PreparedStatement ps =
                    con.prepareStatement(restaurantPerformanceSql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    restaurantLabels.add(rs.getString("name"));

                    restaurantOrders.add(
                            (double) rs.getInt("total_orders"));
                }
            }

            System.out.println(
                    "Reports: All database queries completed successfully!");

        } catch (SQLException e) {

            System.err.println(
                    "ERROR in ReportsServlet while executing: "
                    + currentQuery);

            e.printStackTrace();

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to load reports. Failed query: "
                    + currentQuery);

            return;
        }

        // Send values to Reports.jsp

        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("totalCustomers", totalCustomers);
        request.setAttribute("totalRestaurants", totalRestaurants);

        request.setAttribute(
                "totalRestaurantAdmins", totalRestaurantAdmins);

        request.setAttribute(
                "monthLabelsJson", toJson(monthLabels));

        request.setAttribute(
                "monthlyRevenueJson", numbersToJson(monthlyRevenue));

        request.setAttribute(
                "statusLabelsJson", toJson(statusLabels));

        request.setAttribute(
                "statusValuesJson", numbersToJson(statusValues));

        request.setAttribute(
                "restaurantLabelsJson", toJson(restaurantLabels));

        request.setAttribute(
                "restaurantOrdersJson", numbersToJson(restaurantOrders));

        // Open Reports.jsp

        request.getRequestDispatcher("/Reports.jsp")
                .forward(request, response);
    }
}

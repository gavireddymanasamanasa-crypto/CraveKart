<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.OrderTable" %>

<%
    List<OrderTable> allOrders =
        (List<OrderTable>) request.getAttribute("allOrders");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CraveKart - Manage Orders</title>

    <link rel="stylesheet"
      href="<%= request.getContextPath() %>/AdminOrder.css">
</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <div class="logo">
            <div class="logo-icon">🛍</div>
            <div>
                <h2>Crave<span>Kart</span></h2>
                <p>Admin Panel</p>
            </div>
        </div>

        <nav class="menu">
            <a href="<%= request.getContextPath() %>/super-admin">
                <span>⌂</span> Dashboard
            </a>

            <a href="<%= request.getContextPath() %>/super-admin">
                <span>▣</span> Restaurants
            </a>

            <a href="<%= request.getContextPath() %>/admin/menu">
                <span>🍴</span> Menu Items
            </a>

            <a href="<%= request.getContextPath() %>/admin/orders"
               class="active">
                <span>🛒</span> Orders
            </a>

            <a href="#"><span>♟</span> Customers</a>
            <a href="#"><span>🛵</span> Delivery Partners</a>
            <a href="#"><span>♟</span> Manage Users</a>
            <a href="#"><span>▥</span> Reports</a>
            <a href="#"><span>⚙</span> Settings</a>
        </nav>

        <div class="food-message">
            <div class="food-image">🍲</div>
            <h2>Good Food<br>Good Mood!</h2>
        </div>

        <a href="<%= request.getContextPath() %>/logout"
           class="logout">
            ⇥ Logout
        </a>

    </aside>

    <!-- MAIN CONTENT -->
    <main class="main-content">

        <header class="topbar">
            <h3>Welcome, <span>Super Admin!</span></h3>

            <div class="admin-info">
                <span>👑 Super Admin</span>
                <div class="profile">👤</div>
            </div>
        </header>

        <section class="content-area">

            <div class="page-heading">
                <div>
                    <h1>Manage Orders</h1>
                    <p>View and manage all CraveKart customer orders.</p>
                </div>
            </div>

            <div class="orders-container">

                <div class="search-section">
                    <input type="text"
                           id="orderSearch"
                           placeholder="🔍 Search by order ID or user ID...">

                    <select id="statusFilter">
                        <option value="all">All Orders</option>
                        <option value="placed">Placed</option>
                        <option value="confirmed">Confirmed</option>
                        <option value="preparing">Preparing</option>
                        <option value="out_for_delivery">Out for Delivery</option>
                        <option value="delivered">Delivered</option>
                        <option value="cancelled">Cancelled</option>
                    </select>
                </div>

                <div class="table-wrapper">

                    <table id="ordersTable">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>User ID</th>
                                <th>Order Date</th>
                                <th>Restaurant ID</th>
                                <th>Total Amount</th>
                                <th>Payment Method</th>
                                <th>Order Status</th>
                                <th>Update Status</th>
                            </tr>
                        </thead>

                        <tbody>

                        <%
                        if (allOrders != null && !allOrders.isEmpty()) {

                            for (OrderTable order : allOrders) {

                                String currentStatus = order.getStatus() == null
                                        ? "PLACED" : order.getStatus();
                        %>

                            <tr>
                                <td>#<%= order.getOrderid() %></td>

                                <td><%= order.getUserid() %></td>

                                <td>
                                    <%= order.getOrderdate() == null
                                            ? "-" : order.getOrderdate() %>
                                </td>

                                <td><%= order.getRestaurantid() %></td>

                                <td class="amount">
                                    ₹<%= order.getTotalamount() %>
                                </td>

                                <td>
                                    <%= order.getPaymentmethod() == null
                                            ? "-" : order.getPaymentmethod() %>
                                </td>

                                <td>
                                    <span class="status <%= currentStatus.toLowerCase() %>">
                                        <%= currentStatus.replace("_", " ") %>
                                    </span>
                                </td>

                                <td>
                                    <form action="<%= request.getContextPath() %>/admin/orders"
                                          method="post"
                                          class="status-form">

                                        <input type="hidden"
                                               name="orderid"
                                               value="<%= order.getOrderid() %>">

                                        <select name="status">
                                            <option value="PLACED"
                                                <%= "PLACED".equals(currentStatus) ? "selected" : "" %>>
                                                Placed
                                            </option>

                                            <option value="CONFIRMED"
                                                <%= "CONFIRMED".equals(currentStatus) ? "selected" : "" %>>
                                                Confirmed
                                            </option>

                                            <option value="PREPARING"
                                                <%= "PREPARING".equals(currentStatus) ? "selected" : "" %>>
                                                Preparing
                                            </option>

                                            <option value="OUT_FOR_DELIVERY"
                                                <%= "OUT_FOR_DELIVERY".equals(currentStatus) ? "selected" : "" %>>
                                                Out for Delivery
                                            </option>

                                            <option value="DELIVERED"
                                                <%= "DELIVERED".equals(currentStatus) ? "selected" : "" %>>
                                                Delivered
                                            </option>

                                            <option value="CANCELLED"
                                                <%= "CANCELLED".equals(currentStatus) ? "selected" : "" %>>
                                                Cancelled
                                            </option>
                                        </select>

                                        <button type="submit" class="update-btn">
                                            Update
                                        </button>
                                    </form>
                                </td>
                            </tr>

                        <%
                            }
                        } else {
                        %>

                            <tr>
                                <td colspan="8" class="empty-message">
                                    <h2>🛒 No Orders Found</h2>
                                    <p>Orders will appear here when customers place them.</p>
                                </td>
                            </tr>

                        <%
                        }
                        %>

                        </tbody>
                    </table>

                </div>
            </div>

        </section>
    </main>
</div>

<script>
const searchInput = document.getElementById("orderSearch");
const statusFilter = document.getElementById("statusFilter");

function filterOrders() {
    const searchValue = searchInput.value.toLowerCase();
    const selectedStatus = statusFilter.value;
    const rows = document.querySelectorAll("#ordersTable tbody tr");

    rows.forEach(function(row) {
        const text = row.innerText.toLowerCase();
        const statusElement = row.querySelector(".status");
        const status = statusElement
            ? statusElement.className.replace("status ", "")
            : "";

        const matchesSearch = text.includes(searchValue);
        const matchesStatus =
            selectedStatus === "all" || selectedStatus === status;

        row.style.display =
            matchesSearch && matchesStatus ? "" : "none";
    });
}

searchInput.addEventListener("input", filterOrders);
statusFilter.addEventListener("change", filterOrders);
</script>

</body>
</html>
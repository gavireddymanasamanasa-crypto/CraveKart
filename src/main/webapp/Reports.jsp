
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    java.math.BigDecimal revenue =
        (java.math.BigDecimal) request.getAttribute("totalRevenue");

    if (revenue == null) {
        revenue = java.math.BigDecimal.ZERO;
    }

    Integer totalOrders =
        (Integer) request.getAttribute("totalOrders");

    Integer totalCustomers =
        (Integer) request.getAttribute("totalCustomers");

    Integer totalRestaurants =
        (Integer) request.getAttribute("totalRestaurants");

    Integer totalRestaurantAdmins =
        (Integer) request.getAttribute("totalRestaurantAdmins");

    String monthLabels =
        (String) request.getAttribute("monthLabelsJson");

    String monthlyRevenue =
        (String) request.getAttribute("monthlyRevenueJson");

    String statusLabels =
        (String) request.getAttribute("statusLabelsJson");

    String statusValues =
        (String) request.getAttribute("statusValuesJson");

    String restaurantLabels =
        (String) request.getAttribute("restaurantLabelsJson");

    String restaurantOrders =
        (String) request.getAttribute("restaurantOrdersJson");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Reports - CraveKart</title>

    <link rel="stylesheet"
        href="<%= request.getContextPath() %>/Reports.css">

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>

<body>

<div class="dashboard">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <h2 class="logo">Crave<span>Kart</span></h2>

        <p class="menu-heading">MAIN MENU</p>

        <a href="<%= request.getContextPath() %>/super-admin">
            <span>▦</span> Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/super-admin">
            <span>▣</span> Restaurants
        </a>

        <a href="<%= request.getContextPath() %>/admin/menu">
            <span>🍴</span> Menu Items
        </a>

        <a href="<%= request.getContextPath() %>/admin/orders">
            <span>📦</span> Orders
        </a>

        <a href="<%= request.getContextPath() %>/admin/customers">
            <span>♟</span> Customers
        </a>

        <a href="<%= request.getContextPath() %>/admin/users">
            <span>👥</span> Manage Users
        </a>

        <a href="<%= request.getContextPath() %>/admin/reports"
            class="active">
            <span>📊</span> Reports
        </a>

        <a href="<%= request.getContextPath() %>/logout">
            <span>↪</span> Logout
        </a>

    </aside>


    <!-- MAIN CONTENT -->
    <main class="main-content">

        <div class="topbar">

            <div>
                <h2>Reports & Analytics</h2>
                <p>Monitor your CraveKart business performance</p>
            </div>

            <div class="admin-label">
                Super Admin
            </div>

        </div>


        <!-- SUMMARY CARDS -->
        <section class="stats-grid">

            <div class="stat-card revenue-card">
                <div class="stat-icon">₹</div>
                <p>Total Revenue</p>
                <h2>₹ <%= revenue.toPlainString() %></h2>
                <span>Excluding cancelled orders</span>
            </div>

            <div class="stat-card orders-card">
                <div class="stat-icon">📦</div>
                <p>Total Orders</p>
                <h2><%= totalOrders == null ? 0 : totalOrders %></h2>
                <span>All order statuses</span>
            </div>

            <div class="stat-card customers-card">
                <div class="stat-icon">👥</div>
                <p>Total Customers</p>
                <h2><%= totalCustomers == null ? 0 : totalCustomers %></h2>
                <span>Registered customers</span>
            </div>

            <div class="stat-card restaurants-card">
                <div class="stat-icon">🍴</div>
                <p>Total Restaurants</p>
                <h2><%= totalRestaurants == null ? 0 : totalRestaurants %></h2>
                <span>Registered restaurants</span>
            </div>

        </section>


        <!-- ADDITIONAL STATISTICS -->
        <section class="admin-info">

            <div>
                <span>Restaurant Admins</span>
                <h2><%= totalRestaurantAdmins == null ? 0 : totalRestaurantAdmins %></h2>
            </div>

            <div>
                <span>Report Generated</span>
                <h2>Current Database Data</h2>
            </div>

        </section>


        <!-- CHARTS -->
        <section class="charts-grid">

            <div class="chart-card sales-chart">
                <div class="chart-heading">
                    <h3>Monthly Revenue</h3>
                    <p>Revenue for the last six months</p>
                </div>

                <div class="chart-container">
                    <canvas id="revenueChart"></canvas>
                </div>
            </div>


            <div class="chart-card status-chart">
                <div class="chart-heading">
                    <h3>Order Status Report</h3>
                    <p>Distribution of all orders</p>
                </div>

                <div class="chart-container">
                    <canvas id="statusChart"></canvas>
                </div>
            </div>


            <div class="chart-card restaurant-chart">
                <div class="chart-heading">
                    <h3>Top Restaurants</h3>
                    <p>Top five restaurants by order count</p>
                </div>

                <div class="chart-container">
                    <canvas id="restaurantChart"></canvas>
                </div>
            </div>

        </section>

    </main>
</div>


<script>

const monthLabels = <%= monthLabels == null ? "[]" : monthLabels %>;
const monthlyRevenue = <%= monthlyRevenue == null ? "[]" : monthlyRevenue %>;

const statusLabels = <%= statusLabels == null ? "[]" : statusLabels %>;
const statusValues = <%= statusValues == null ? "[]" : statusValues %>;

const restaurantLabels =
    <%= restaurantLabels == null ? "[]" : restaurantLabels %>;

const restaurantOrders =
    <%= restaurantOrders == null ? "[]" : restaurantOrders %>;


// MONTHLY REVENUE CHART
new Chart(document.getElementById("revenueChart"), {

    type: "bar",

    data: {
        labels: monthLabels,

        datasets: [{
            label: "Revenue (₹)",
            data: monthlyRevenue,
            backgroundColor: "#f15a24",
            borderRadius: 7,
            barThickness: 35
        }]
    },

    options: {
        responsive: true,
        maintainAspectRatio: false,

        plugins: {
            legend: {
                display: false
            }
        },

        scales: {
            y: {
                beginAtZero: true,
                ticks: {
                    callback: function(value) {
                        return "₹" + value;
                    }
                }
            }
        }
    }
});


// ORDER STATUS CHART
new Chart(document.getElementById("statusChart"), {

    type: "doughnut",

    data: {
        labels: statusLabels,

        datasets: [{
            data: statusValues,
            backgroundColor: [
                "#f15a24",
                "#2878d0",
                "#19b7a5",
                "#e9a23b",
                "#d94b62",
                "#8064a2"
            ],
            borderWidth: 2,
            borderColor: "#ffffff"
        }]
    },

    options: {
        responsive: true,
        maintainAspectRatio: false,

        plugins: {
            legend: {
                position: "bottom"
            }
        }
    }
});


// TOP RESTAURANTS CHART
new Chart(document.getElementById("restaurantChart"), {

    type: "bar",

    data: {
        labels: restaurantLabels,

        datasets: [{
            label: "Total Orders",
            data: restaurantOrders,
            backgroundColor: "#2878d0",
            borderRadius: 7
        }]
    },

    options: {
        indexAxis: "y",
        responsive: true,
        maintainAspectRatio: false,

        plugins: {
            legend: {
                display: false
            }
        },

        scales: {
            x: {
                beginAtZero: true,
                ticks: {
                    precision: 0
                }
            }
        }
    }
});

</script>

</body>
</html>

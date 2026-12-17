
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.OrderTable" %>

<%
    List<OrderTable> orders =
        (List<OrderTable>) request.getAttribute("orders");

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Orders - CraveKart</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* Main Background */
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #24171B, #332027);
    color: #FFF5F0;
    min-height: 100vh;
}

/* Header */
header {
    background: #1D1116;
    padding: 22px 8%;
    border-bottom: 1px solid rgba(255, 194, 26, 0.2);
}

header h2 {
    color: #FF6A2B;
}

/* Main Container */
.container {
    width: 85%;
    max-width: 1100px;
    margin: 45px auto;
}

/* Main Heading */
h1 {
    margin-bottom: 10px;
    color: #FFF5F0;
}

.subtitle {
    color: #D8C0C8;
    margin-bottom: 30px;
}

/* Order Card */
.order-card {
    background: #3B272F;
    color: #FFF5F0;
    padding: 25px;
    border-radius: 14px;
    margin-bottom: 20px;
    border: 1px solid #70404D;
    box-shadow: 0 5px 18px rgba(0,0,0,.20);
    transition: 0.3s ease;
}

.order-card:hover {
    border-color: #C18A36;
    transform: translateY(-2px);
}

/* Order Top */
.order-top {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 20px;
}

.order-id {
    color: #FFC21A;
    font-size: 18px;
    font-weight: bold;
}

.order-date {
    color: #D8C0C8;
    margin-top: 8px;
}

/* Order Information */
.order-info {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 15px;
    border-top: 1px solid #70404D;
    padding-top: 18px;
}

.info-label {
    color: #D8C0C8;
    font-size: 13px;
    margin-bottom: 7px;
}

.info-value {
    font-weight: bold;
    color: #FFF5F0;
}

/* Order Status */
.status {
    color: #FFC21A;
    font-weight: bold;
}

/* View Order Button */
.view-btn {
    display: inline-block;
    margin-top: 20px;
    background: #FFC21A;
    color: #30151D;
    padding: 11px 22px;
    border-radius: 7px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s ease;
    border: 1px solid #FFC21A;
}

.view-btn:hover {
    background: #FF9F1C;
    color: #24171B;
    border-color: #FF9F1C;
    transform: translateY(-2px);
}

/* Empty Orders */
.empty-orders {
    background: #3B272F;
    padding: 45px 20px;
    border-radius: 14px;
    text-align: center;
    color: #D8C0C8;
    border: 1px solid #70404D;
    box-shadow: 0 5px 18px rgba(0,0,0,.20);
}

.empty-orders h2 {
    color: #FFC21A;
    margin-bottom: 12px;
}

/* Responsive Design */
@media(max-width:600px) {

    .container {
        width: 92%;
    }

    .order-card {
        padding: 18px;
    }

}

</style>

</head>

<body>

<header>
    <h2>CraveKart</h2>
</header>

<div class="container">

    <h1>My Orders 📦</h1>

    <p class="subtitle">
        Track and view your previous orders.
    </p>

    <% if (orders != null && !orders.isEmpty()) { %>

        <% for (OrderTable order : orders) { %>

            <div class="order-card">

                <div class="order-top">

                    <div>

                        <div class="order-id">
                            Order #<%= order.getOrderid() %>
                        </div>

                        <div class="order-date">
                            <%= order.getOrderdate() %>
                        </div>

                    </div>

                    <div class="status">
                        <%= order.getStatus() %>
                    </div>

                </div>

                <div class="order-info">

                    <div>

                        <div class="info-label">
                            Total Amount
                        </div>

                        <div class="info-value">
                            ₹<%= order.getTotalamount() %>
                        </div>

                    </div>

                    <div>

                        <div class="info-label">
                            Payment Method
                        </div>

                        <div class="info-value">
                            <%= order.getPaymentmethod() %>
                        </div>

                    </div>

                </div>

                <a class="view-btn"
                   href="<%= contextPath %>/OrderDetailsServlet?orderid=<%= order.getOrderid() %>">
                   View Order
                </a>

            </div>

        <% } %>

    <% } else { %>

        <div class="empty-orders">

            <h2>No Orders Yet!</h2>

            <p>Your placed orders will appear here.</p>

        </div>

    <% } %>

</div>

</body>
</html>

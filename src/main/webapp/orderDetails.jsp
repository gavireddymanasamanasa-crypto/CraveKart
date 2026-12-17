
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.tap.model.OrderTable" %>
<%@ page import="com.tap.model.OrderItem" %>
<%@ page import="com.tap.model.Menu" %>

<%
    OrderTable order =
        (OrderTable) request.getAttribute("order");

    List<Map<String, Object>> orderedItems =
        (List<Map<String, Object>>) request.getAttribute("orderedItems");

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Order Details - CraveKart</title>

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
    max-width: 1000px;
    margin: 40px auto;
}

/* Back to Orders Button */
.back-link {
    display: inline-block;
    background: #FFC21A;
    color: #30151D;
    text-decoration: none;
    padding: 11px 22px;
    border-radius: 8px;
    margin-bottom: 25px;
    font-weight: bold;
    transition: 0.3s ease;
    border: 1px solid #FFC21A;
}

.back-link:hover {
    background: #FF9F1C;
    color: #24171B;
    transform: translateY(-2px);
}

/* Heading */
h1 {
    margin-bottom: 10px;
    color: #FFF5F0;
}

.subtitle {
    color: #D8C0C8;
    margin-bottom: 25px;
}

/* Order Summary */
.order-summary {
    background: #3B272F;
    padding: 25px;
    border-radius: 14px;
    margin-bottom: 25px;
    border: 1px solid #70404D;
}

/* Summary Grid */
.summary-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 22px;
}

.info-label {
    color: #D8C0C8;
    font-size: 13px;
    margin-bottom: 7px;
}

.info-value {
    font-weight: bold;
    overflow-wrap: anywhere;
    color: #FFF5F0;
}

.status {
    color: #FFC21A;
}

/* Items Heading */
.items-heading {
    margin: 25px 0 18px;
    color: #FFF5F0;
}

/* Individual Item Card */
.item-card {
    display: flex;
    align-items: center;
    gap: 20px;
    background: #3B272F;
    padding: 18px;
    border-radius: 12px;
    margin-bottom: 15px;
    border: 1px solid #70404D;
    transition: 0.3s ease;
}

.item-card:hover {
    border-color: #C18A36;
    transform: translateY(-2px);
}

/* Food Image */
.item-image {
    width: 110px;
    height: 100px;
    object-fit: cover;
    border-radius: 9px;
    background: #50343D;
}

/* Item Details */
.item-details {
    flex: 1;
}

.item-details h3 {
    margin-bottom: 9px;
    color: #FFF5F0;
}

.item-details p {
    color: #D8C0C8;
    margin-bottom: 6px;
    font-size: 14px;
}

.item-price {
    color: #FFC21A !important;
    font-weight: bold;
}

/* Order Total */
.total-box {
    background: #3B272F;
    padding: 22px;
    border-radius: 12px;
    margin-top: 25px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    border: 1px solid #70404D;
    color: #FFF5F0;
}

.total-box strong {
    color: #FFC21A;
    font-size: 21px;
}

/* Empty Items */
.empty-items {
    background: #3B272F;
    padding: 30px;
    border-radius: 12px;
    color: #D8C0C8;
    text-align: center;
    border: 1px solid #70404D;
}

/* Responsive Design */
@media(max-width: 600px) {

    .container {
        width: 92%;
    }

    .summary-grid {
        grid-template-columns: 1fr;
    }

    .item-card {
        align-items: flex-start;
        gap: 12px;
    }

    .item-image {
        width: 85px;
        height: 85px;
    }

}

</style>

</head>

<body>

<header>
    <h2>CraveKart</h2>
</header>

<div class="container">

    <a class="back-link"
       href="<%= contextPath %>/OrdersServlet">
       ← Back to My Orders
    </a>

    <h1>Order Details 📦</h1>

    <p class="subtitle">
        Here are the items included in your order.
    </p>

    <% if (order != null) { %>

    <div class="order-summary">

        <div class="summary-grid">

            <div>
                <div class="info-label">Order ID</div>
                <div class="info-value">
                    #<%= order.getOrderid() %>
                </div>
            </div>

            <div>
                <div class="info-label">Order Date</div>
                <div class="info-value">
                    <%= order.getOrderdate() %>
                </div>
            </div>

            <div>
                <div class="info-label">Order Status</div>
                <div class="info-value status">
                    <%= order.getStatus() %>
                </div>
            </div>

            <div>
                <div class="info-label">Payment Method</div>
                <div class="info-value">
                    <%= order.getPaymentmethod() %>
                </div>
            </div>

        </div>

    </div>

    <h2 class="items-heading">Items Ordered</h2>

    <% if (orderedItems != null && !orderedItems.isEmpty()) { %>

        <% for (Map<String, Object> details : orderedItems) {

            OrderItem item = (OrderItem) details.get("item");
            Menu menu = (Menu) details.get("menu");

            String imagePath = "";

            if (menu != null && menu.getImagePath() != null) {

                imagePath = menu.getImagePath();

                if (!imagePath.startsWith("http://")
                    && !imagePath.startsWith("https://")) {

                    if (imagePath.startsWith("/")) {
                        imagePath = contextPath + imagePath;
                    } else {
                        imagePath = contextPath + "/" + imagePath;
                    }
                }
            }

        %>

        <div class="item-card">

            <% if (!imagePath.isEmpty()) { %>

                <img class="item-image"
                     src="<%= imagePath %>"
                     alt="Food item">

            <% } else { %>

                <div class="item-image"></div>

            <% } %>

            <div class="item-details">

                <h3>
                    <%= menu != null ? menu.getItemname() : "Food item unavailable" %>
                </h3>

                <p>
                    Quantity: <%= item.getQuantity() %>
                </p>

                <p class="item-price">
                    Item Total: ₹<%= item.getItemtotal() %>
                </p>

            </div>

        </div>

        <% } %>

        <div class="total-box">

            <span>Order Total</span>

            <strong>
                ₹<%= order.getTotalamount() %>
            </strong>

        </div>

    <% } else { %>

        <div class="empty-items">
            No items found for this order.
        </div>

    <% } %>

    <% } %>

</div>

</body>
</html>

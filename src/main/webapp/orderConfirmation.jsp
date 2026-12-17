
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.tap.model.OrderTable" %>
<%@ page import="com.tap.model.OrderItem" %>
<%@ page import="com.tap.model.Menu" %>
<%@ page import="com.tap.service.OrderUtil" %>

<%
    OrderTable orderTable =
        (OrderTable) request.getAttribute("orderTable");

    List<Map<String, Object>> orderedItems =
        (List<Map<String, Object>>) request.getAttribute("orderedItems");

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0">

    <title>Order Confirmation | CraveKart</title>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@700;800&display=swap"
        rel="stylesheet">

    <link rel="stylesheet"
        href="<%= contextPath %>/orderConformation.css">

</head>

<body>

<div class="confirmation-container">

    <!-- Success Message -->

    <div class="success-section">

        <div class="success-icon">&#10003;</div>

        <h1>Order Placed Successfully!</h1>

        <p>
            Thank you for ordering with CraveKart.
            Your delicious food is on its way!
        </p>

    </div>

    <% if (orderTable != null) { %>

    <!-- Order Information -->

    <div class="order-details">

        <h2>Order Details</h2>

        <div class="details-grid">

            <div class="detail-item">

                <span>Order ID</span>

                <strong>
                    #<%= orderTable.getOrderid() %>
                </strong>

            </div>

            <div class="detail-item">

                <span>Order Date</span>

                <strong>
                    <%= new java.text.SimpleDateFormat(
                        "dd MMM yyyy, hh:mm a"
                    ).format(orderTable.getOrderdate()) %>
                </strong>

            </div>

            <!-- Updated Payment Method -->

            <div class="detail-item">

                <span>Payment Method</span>

                <strong>
                    <%= OrderUtil.label(
                        orderTable.getPaymentmethod()) %>
                </strong>

            </div>

            <div class="detail-item">

                <span>Order Status</span>

                <strong class="status">
                    <%= orderTable.getStatus() %>
                </strong>

            </div>

        </div>

    </div>

    <!-- Ordered Food Items -->

    <div class="ordered-items-section">

        <h2>Your Ordered Items</h2>

        <% if (orderedItems != null && !orderedItems.isEmpty()) { %>

            <% for (Map<String, Object> item : orderedItems) {

                OrderItem orderItem =
                    (OrderItem) item.get("orderItem");

                Menu menu =
                    (Menu) item.get("menu");

                String img = menu.getImagePath();

                String imgSrc = null;

                if (img != null && !img.trim().isEmpty()) {

                    img = img.trim();

                    if (img.startsWith("http://")
                            || img.startsWith("https://")) {

                        imgSrc = img;

                    } else if (img.startsWith("/")) {

                        imgSrc = contextPath + img;

                    } else {

                        imgSrc = contextPath + "/" + img;
                    }
                }
            %>

            <div class="food-item">

                <div class="food-thumb">

                    <% if (imgSrc != null) { %>

                        <img src="<%= imgSrc %>"
                            alt="<%= menu.getItemname() %>">

                    <% } else { %>

                        <div class="no-image">
                            No Image
                        </div>

                    <% } %>

                </div>

                <div class="food-info">

                    <h3>
                        <%= menu.getItemname() %>
                    </h3>

                    <p>
                        <%= menu.getDescription() %>
                    </p>

                    <span>
                        Quantity: <%= orderItem.getQuantity() %>
                    </span>

                </div>

                <div class="food-price">

                    <strong>
                        ₹<%= orderItem.getItemtotal() %>
                    </strong>

                </div>

            </div>

            <% } %>

        <% } else { %>

            <p class="empty-message">
                No ordered items found.
            </p>

        <% } %>

    </div>

    <!-- Bill Summary -->

    <div class="bill-summary">

        <h2>Bill Summary</h2>

        <div class="bill-row">

            <span>Total Items</span>

            <strong>

                <%
                    int totalItems = 0;

                    if (orderedItems != null) {

                        for (Map<String, Object> item : orderedItems) {

                            OrderItem orderItem =
                                (OrderItem) item.get("orderItem");

                            totalItems += orderItem.getQuantity();
                        }
                    }
                %>

                <%= totalItems %>

            </strong>

        </div>

        <div class="bill-row total-row">

            <span>Total Amount</span>

            <strong>
                ₹<%= orderTable.getTotalamount() %>
            </strong>

        </div>

    </div>

    <% } else { %>

        <p class="empty-message">
            Order details are not available.
        </p>

    <% } %>

    <!-- Order Progress -->

    <div class="next-steps">

        <h2>What happens next?</h2>

        <div class="steps-row">

            <div class="step done">

                <div class="step-circle">&#10003;</div>

                <h4>Order Placed</h4>

                <p>We have received your order</p>

            </div>

            <div class="step">

                <div class="step-circle">2</div>

                <h4>Preparing</h4>

                <p>Restaurant is cooking your food</p>

            </div>

            <div class="step">

                <div class="step-circle">3</div>

                <h4>Out for Delivery</h4>

                <p>Delivery partner is on the way</p>

            </div>

            <div class="step">

                <div class="step-circle">4</div>

                <h4>Delivered</h4>

                <p>Enjoy your meal!</p>

            </div>

        </div>

    </div>

    <!-- Buttons -->

    <div class="continue-section">

        <p>Thank you for choosing CraveKart ❤️</p>

        <div class="btn-row">

            <a href="<%= contextPath %>/callRestaurantServlet"
                class="continue-btn">
                Order More Food
            </a>

            <button type="button"
                class="print-btn"
                onclick="window.print()">
                Print Receipt
            </button>

        </div>

    </div>

</div>

<script>

    var steps = document.querySelectorAll(".steps-row .step");

    steps.forEach(function(step, index) {

        step.addEventListener("click", function() {

            steps.forEach(function(s, i) {

                var circle = s.querySelector(".step-circle");

                if (i <= index) {

                    s.classList.add("done");

                    circle.innerHTML = "&#10003;";

                } else {

                    s.classList.remove("done");

                    circle.textContent = i + 1;
                }

            });

        });

    });

</script>

</body>
</html>

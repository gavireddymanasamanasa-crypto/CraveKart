<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Restaurant" %>

<%
    Restaurant r = (Restaurant) request.getAttribute("restaurant");

    String imagePath = (r == null) ? null : r.getImagePath();
    boolean hasImage = imagePath != null && !imagePath.trim().isEmpty();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Restaurant - CraveKart</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/restaurant.css">
</head>

<body>

<header class="topbar">
    <h3>Crave<span>Kart</span> Admin Panel</h3>

    <a href="${pageContext.request.contextPath}/super-admin" class="back-link">
        ← Back to Restaurants
    </a>
</header>

<main class="page">

    <div class="card">

        <% if (r != null) { %>

        <% if (hasImage) { %>
            <img class="view-image"
                 src="<%= request.getContextPath() + "/" + imagePath %>"
                 alt="<%= r.getName() %>"
                 onerror="this.style.display='none';">
        <% } %>

        <h1><%= r.getName() %></h1>

        <p class="subtitle"><%= r.getCuisineType() %></p>

        <div class="detail-list">
            <p><strong>Address:</strong> <%= r.getAddress() %></p>
            <p><strong>Rating:</strong> ⭐ <%= r.getRating() %></p>
            <p><strong>Delivery time:</strong> <%= r.getDeliveryTime() %> mins</p>
            <p><strong>Status:</strong>
                <span class="badge <%= r.getIsActive() ? "on" : "off" %>">
                    <%= r.getIsActive() ? "Active" : "Inactive" %>
                </span>
            </p>
        </div>

        <div class="buttons">
            <a href="${pageContext.request.contextPath}/admin/restaurant/edit?id=<%= r.getRestaurantid() %>"
               class="save-btn">Edit</a>

            <a href="${pageContext.request.contextPath}/super-admin"
               class="cancel-btn">Back</a>
        </div>

        <% } else { %>

            <h1>Restaurant not found</h1>

        <% } %>

    </div>

</main>

</body>
</html>
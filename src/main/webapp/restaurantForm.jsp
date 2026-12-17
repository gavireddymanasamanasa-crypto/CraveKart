<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Restaurant" %>

<%!
    String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;");
    }
%>

<%
    String mode = (String) request.getAttribute("mode");
    boolean edit = "edit".equals(mode);

    Restaurant r = (Restaurant) request.getAttribute("restaurant");

    String action = request.getContextPath()
            + (edit ? "/admin/restaurant/edit" : "/admin/restaurant/add");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= edit ? "Edit" : "Add" %> Restaurant - CraveKart</title>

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

        <h1><%= edit ? "Edit Restaurant" : "Add New Restaurant" %></h1>
        <p class="subtitle">
            <%= edit ? "Update the restaurant details below."
                     : "Fill in the details to add a restaurant to CraveKart." %>
        </p>

        <form action="<%= action %>" method="post">

            <% if (edit && r != null) { %>
                <input type="hidden" name="id" value="<%= r.getRestaurantid() %>">
            <% } %>

            <div class="form-group">
                <label for="name">Restaurant Name</label>
                <input type="text" id="name" name="name"
                       value="<%= edit && r != null ? esc(r.getName()) : "" %>"
                       placeholder="e.g. Royal Chicken" required>
            </div>

            <div class="form-group">
                <label for="cuisineType">Cuisine Type</label>
                <input type="text" id="cuisineType" name="cuisineType"
                       value="<%= edit && r != null ? esc(r.getCuisineType()) : "" %>"
                       placeholder="e.g. Indian, Biryani" required>
            </div>

            <div class="form-group">
                <label for="address">Address</label>
                <textarea id="address" name="address"
                          placeholder="Enter the restaurant address"
                          required><%= edit && r != null ? esc(r.getAddress()) : "" %></textarea>
            </div>

            <div class="row">

                <div class="form-group">
                    <label for="rating">Rating (0 - 5)</label>
                    <input type="number" id="rating" name="rating"
                           min="0" max="5" step="0.1"
                           value="<%= edit && r != null ? r.getRating() : "4.0" %>"
                           required>
                </div>

                <div class="form-group">
                    <label for="deliveryTime">Delivery Time (mins)</label>
                    <input type="number" id="deliveryTime" name="deliveryTime"
                           min="5" max="180"
                           value="<%= edit && r != null ? r.getDeliveryTime() : "30" %>"
                           required>
                </div>

            </div>

            <div class="form-group">
                <label for="imagePath">Image Path</label>
                <input type="text" id="imagePath" name="imagePath"
                       value="<%= edit && r != null ? esc(r.getImagePath()) : "" %>"
                       placeholder="e.g. assets/restaurants/01.jpeg">
            </div>

            <div class="form-group">
                <label for="isActive">Status</label>
                <select id="isActive" name="isActive">
                    <option value="true"
                        <%= !edit || (r != null && r.getIsActive()) ? "selected" : "" %>>Active</option>
                    <option value="false"
                        <%= edit && r != null && !r.getIsActive() ? "selected" : "" %>>Inactive</option>
                </select>
            </div>

            <div class="buttons">
                <button type="submit" class="save-btn">
                    <%= edit ? "Update Restaurant" : "Add Restaurant" %>
                </button>

                <a href="${pageContext.request.contextPath}/super-admin"
                   class="cancel-btn">Cancel</a>
            </div>

        </form>

    </div>

</main>

</body>
</html>
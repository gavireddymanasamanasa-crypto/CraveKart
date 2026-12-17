<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Menu" %>

<%!
    String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;");
    }
%>

<%
    String ctx = request.getContextPath();

    boolean edit = "edit".equals(request.getAttribute("mode"));

    Menu m = (Menu) request.getAttribute("menu");

    int restaurantid = (Integer) request.getAttribute("restaurantid");

    String action = ctx + (edit ? "/admin/menu/edit" : "/admin/menu/add");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= edit ? "Edit" : "Add" %> Menu Item - CraveKart</title>
    <link rel="stylesheet" href="<%= ctx %>/restaurant.css">
</head>

<body>

<header class="topbar">
    <h3>Crave<span>Kart</span> Admin Panel</h3>

    <a href="<%= ctx %>/admin/menu?restaurantid=<%= restaurantid %>" class="back-link">
        ← Back to Menu Items
    </a>
</header>

<main class="page">

    <div class="card">

        <h1><%= edit ? "Edit Menu Item" : "Add Menu Item" %></h1>
        <p class="subtitle">
            <%= edit ? "Update the dish details below."
                     : "Fill in the details of the new dish." %>
        </p>

        <form action="<%= action %>" method="post">

            <input type="hidden" name="restaurantid" value="<%= restaurantid %>">

            <% if (edit && m != null) { %>
                <input type="hidden" name="id" value="<%= m.getMenuid() %>">
            <% } %>

            <div class="form-group">
                <label for="itemname">Dish Name</label>
                <input type="text" id="itemname" name="itemname"
                       value="<%= edit && m != null ? esc(m.getItemname()) : "" %>"
                       placeholder="e.g. Chicken Biryani" required>
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description"
                          placeholder="Short description of the dish"
                          required><%= edit && m != null ? esc(m.getDescription()) : "" %></textarea>
            </div>

            <div class="form-group">
                <label for="price">Price (₹)</label>
                <input type="number" id="price" name="price"
                       min="0" step="0.01"
                       value="<%= edit && m != null ? m.getPrice() : "" %>"
                       placeholder="e.g. 250" required>
            </div>

            <div class="form-group">
                <label for="imagePath">Image Path or URL</label>
                <input type="text" id="imagePath" name="imagePath"
                       value="<%= edit && m != null ? esc(m.getImagePath()) : "" %>"
                       placeholder="e.g. assets/menu/biryani.jpg">
            </div>

            <div class="form-group">
                <label for="isAvailable">Availability</label>
                <select id="isAvailable" name="isAvailable">
                    <option value="true"
                        <%= !edit || (m != null && m.getIsAvailable()) ? "selected" : "" %>>Available</option>
                    <option value="false"
                        <%= edit && m != null && !m.getIsAvailable() ? "selected" : "" %>>Not Available</option>
                </select>
            </div>

            <div class="buttons">
                <button type="submit" class="save-btn">
                    <%= edit ? "Update Menu Item" : "Add Menu Item" %>
                </button>

                <a href="<%= ctx %>/admin/menu?restaurantid=<%= restaurantid %>"
                   class="cancel-btn">Cancel</a>
            </div>

        </form>

    </div>

</main>

</body>
</html>
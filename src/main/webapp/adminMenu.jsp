<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tap.model.Menu, com.tap.model.Restaurant" %>

<%!
    String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;");
    }
%>

<%
    String ctx = request.getContextPath();

    List<Restaurant> restaurants =
        (List<Restaurant>) request.getAttribute("restaurants");

    List<Menu> menuItems =
        (List<Menu>) request.getAttribute("menuItems");

    int selectedId = (Integer) request.getAttribute("selectedRestaurantId");

    String selectedName = "";
    if (restaurants != null) {
        for (Restaurant r : restaurants) {
            if (r.getRestaurantid() == selectedId) {
                selectedName = r.getName();
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Menu Items - CraveKart Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/restaurant.css">
</head>

<body>

<header class="topbar">
    <h3>Crave<span>Kart</span> Admin Panel</h3>

    <a href="<%= ctx %>/super-admin" class="back-link">
        ← Back to Restaurants
    </a>
</header>

<main class="page">

    <div class="card wide">

        <h1>Menu Items</h1>
        <p class="subtitle">Add, edit and remove the dishes of each restaurant.</p>

        <!-- CHOOSE RESTAURANT + ADD BUTTON -->
        <div class="toolbar">

            <div class="form-group">
                <label for="restaurantPicker">Restaurant</label>

                <select id="restaurantPicker"
                        onchange="location.href='<%= ctx %>/admin/menu?restaurantid=' + this.value">

                    <% if (restaurants != null) {
                           for (Restaurant r : restaurants) { %>

                        <option value="<%= r.getRestaurantid() %>"
                            <%= r.getRestaurantid() == selectedId ? "selected" : "" %>>
                            <%= esc(r.getName()) %>
                        </option>

                    <%     }
                       } %>

                </select>
            </div>

            <% if (selectedId > 0) { %>
                <a href="<%= ctx %>/admin/menu/add?restaurantid=<%= selectedId %>"
                   class="save-btn">+ Add Menu Item</a>
            <% } %>

        </div>

        <h2 class="section-title">
            <%= esc(selectedName) %>
            <small>(<%= menuItems == null ? 0 : menuItems.size() %> items)</small>
        </h2>

        <!-- MENU ITEMS -->
        <div class="menu-grid">

        <%
        if (menuItems != null && !menuItems.isEmpty()) {

            for (Menu m : menuItems) {

                String img = m.getImagePath();
                String imgSrc = "";

                if (img != null && !img.trim().isEmpty()) {
                    img = img.trim();
                    imgSrc = (img.startsWith("http://") || img.startsWith("https://"))
                            ? img : ctx + "/" + img;
                }
        %>

            <div class="menu-item">

                <% if (!imgSrc.isEmpty()) { %>
                    <img src="<%= imgSrc %>" alt="<%= esc(m.getItemname()) %>"
                         onerror="this.style.display='none';">
                <% } %>

                <div class="menu-body">

                    <h3><%= esc(m.getItemname()) %></h3>

                    <p class="desc"><%= esc(m.getDescription()) %></p>

                    <div class="menu-row">
                        <span class="price">₹<%= m.getPrice() %></span>

                        <span class="badge <%= m.getIsAvailable() ? "on" : "off" %>">
                            <%= m.getIsAvailable() ? "Available" : "Not Available" %>
                        </span>
                    </div>

                    <div class="menu-actions">

                        <a href="<%= ctx %>/admin/menu/edit?id=<%= m.getMenuid() %>"
                           class="edit-link">✎ Edit</a>

                        <a href="<%= ctx %>/admin/menu/delete?id=<%= m.getMenuid() %>&restaurantid=<%= selectedId %>"
                           class="delete-link"
                           onclick="return confirm('Delete this menu item?');">▤ Delete</a>

                    </div>

                </div>

            </div>

        <%
            }

        } else {
        %>

            <p class="empty">No menu items yet. Click "Add Menu Item" to create the first one.</p>

        <%
        }
        %>

        </div>

    </div>

</main>

</body>
</html>
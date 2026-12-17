<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Restaurant" %>

<%
    List<Restaurant> allRestaurant =
        (List<Restaurant>) request.getAttribute("allRestaurant");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CraveKart - Super Admin</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/superadmin.css">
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

    <a href="${pageContext.request.contextPath}/super-admin" class="active">
        <span>⌂</span> Dashboard
    </a>

    <a href="${pageContext.request.contextPath}/super-admin">
        <span>▣</span> Restaurants
    </a>

    <a href="${pageContext.request.contextPath}/admin/menu">
        <span>🍴</span> Menu Items
    </a>
    <a href="${pageContext.request.contextPath}/admin/orders">
    <span>🛒</span> Orders
</a>
<a href="<%= request.getContextPath() %>/admin/customers">
    <span>♟</span> Customers
</a>
<a href="<%= request.getContextPath() %>/admin/users">
    <span>👥</span> Manage Users
</a>
<a href="<%= request.getContextPath() %>/admin/reports">
    <span>📊</span> Reports
</a>
<a href="<%= request.getContextPath() %>/admin/settings">
    <span>⚙</span> Settings
</a>

    <!-- These pages are not created yet -->


    <a href="#"><span>🛵</span> Delivery Partners</a>
    
  
  

</nav>

        <div class="food-message">
            <div class="food-image">🍲</div>
            <h2>Good Food<br>Good Mood!</h2>
        </div>

        <a href="${pageContext.request.contextPath}/logout"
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

            <!-- PAGE HEADING -->

            <div class="page-heading">

                <div class="heading-left">
                    <div class="heading-icon">▣</div>

                    <div>
                        <h1>Manage Restaurants</h1>
                        <p>Add, view, update and manage restaurants on CraveKart</p>
                    </div>
                </div>

                <a href="${pageContext.request.contextPath}/admin/restaurant/add"
                   class="add-btn">
                    <span>+</span> Add Restaurant
                </a>

            </div>


            <!-- SEARCH AND FILTER -->

            <div class="restaurant-container">

                <div class="search-section">

                    <input type="text"
                           id="restaurantSearch"
                           placeholder="🔍  Search restaurants...">

                    <select id="statusFilter">
                        <option value="all">All Restaurants</option>
                        <option value="active">Active</option>
                        <option value="inactive">Inactive</option>
                    </select>

                </div>


                <!-- RESTAURANT LIST -->

                <div class="restaurant-list">

                    <%
                    if (allRestaurant != null && !allRestaurant.isEmpty()) {

                        for (Restaurant restaurant : allRestaurant) {

                            String status = restaurant.getIsActive()
                                    ? "Active" : "Inactive";

                            String imagePath = restaurant.getImagePath();

                            String imageUrl = request.getContextPath()
                                    + "/" + (imagePath == null ? "" : imagePath);
                    %>

                    <div class="restaurant-card"
                         data-name="<%= restaurant.getName() == null ? "" : restaurant.getName().toLowerCase() %>"
                         data-status="<%= status.toLowerCase() %>">

                        <!-- RESTAURANT IMAGE -->

                        <div class="restaurant-image">

                            <% if (imagePath != null && !imagePath.trim().isEmpty()) { %>

                                <img src="<%= imageUrl %>"
                                     alt="Restaurant Image"
                                     onerror="this.style.display='none';">

                            <% } else { %>

                                <div class="no-image">🍽️</div>

                            <% } %>

                        </div>


                        <!-- RESTAURANT DETAILS -->

                        <div class="restaurant-details">

                            <h2><%= restaurant.getName() %></h2>

                            <p class="cuisine">
                                <%= restaurant.getCuisineType() %>
                            </p>

                            <p class="location">
                                📍 <%= restaurant.getAddress() %>
                            </p>

                            <p class="rating">
                                ⭐ <%= restaurant.getRating() %>
                                &nbsp; | &nbsp;
                                🚚 <%= restaurant.getDeliveryTime() %> mins
                            </p>

                        </div>


                        <!-- STATUS -->

                        <div class="restaurant-status">

                            <span class="status <%= status.toLowerCase() %>">
                                ● <%= status %>
                            </span>

                            <p>Restaurant</p>

                        </div>


                       
<!-- ACTION BUTTONS -->
<div class="action-buttons">

    <a href="${pageContext.request.contextPath}/admin/restaurant/view?id=<%= restaurant.getRestaurantid() %>"
       class="view-btn">
        ◉ View
    </a>

    <a href="${pageContext.request.contextPath}/admin/restaurant/edit?id=<%= restaurant.getRestaurantid() %>"
       class="edit-btn">
        ✎ Edit
    </a>

    <a href="${pageContext.request.contextPath}/admin/restaurant/delete?id=<%= restaurant.getRestaurantid() %>"
       class="delete-btn"
       onclick="return confirm('Are you sure you want to delete this restaurant?');">
        ▤ Delete
    </a>

    <a href="<%= request.getContextPath() %>/admin/menu?restaurantid=<%= restaurant.getRestaurantid() %>"
       class="view-btn">
        🍴 View Menu Items
    </a>

</div>
                        

                    </div>

                    <%
                        }

                    } else {
                    %>

                        <div class="empty-message">
                            <h2>🍽️ No Restaurants Found</h2>
                            <p>Add your first restaurant to CraveKart.</p>
                        </div>

                    <%
                    }
                    %>

                </div>

            </div>

        </section>

    </main>

</div>


<!-- SEARCH FUNCTION -->

<script>

const searchInput = document.getElementById("restaurantSearch");
const statusFilter = document.getElementById("statusFilter");

function filterRestaurants() {

    const searchValue = searchInput.value.toLowerCase();
    const selectedStatus = statusFilter.value;

    const cards = document.querySelectorAll(".restaurant-card");

    cards.forEach(function(card) {

        const name = card.dataset.name;
        const status = card.dataset.status;

        const matchesName = name.includes(searchValue);

        const matchesStatus =
            selectedStatus === "all" ||
            selectedStatus === status;

        card.style.display =
            matchesName && matchesStatus ? "flex" : "none";

    });
}

searchInput.addEventListener("input", filterRestaurants);
statusFilter.addEventListener("change", filterRestaurants);

</script>

</body>
</html>

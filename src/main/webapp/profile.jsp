
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    String updated = request.getParameter("updated");
    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Profile - CraveKart</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/profile.css">
</head>

<body>

<!-- NAVBAR -->
<header class="navbar">

    <a href="<%= request.getContextPath() %>/callRestaurantServlet"
       class="logo">
        <span class="logo-icon">🛍️</span>
        Crave<span>Kart</span>
    </a>

    <nav>
        <a href="<%= request.getContextPath() %>/callRestaurantServlet">
            Home
        </a>

        <a href="<%= request.getContextPath() %>/ProfileServlet"
           class="active">
            👤 Profile
        </a>
    </nav>

</header>


<!-- PROFILE PAGE -->
<main class="profile-page">

    <section class="profile-layout">

        <!-- LEFT SIDEBAR -->
        <aside class="profile-sidebar">

            <div class="avatar-circle">
                <span>👤</span>
            </div>

            <h1>My Profile</h1>

            <p class="sidebar-description">
                Manage your CraveKart account details
            </p>

            <div class="sidebar-line"></div>

            <div class="food-message">

                <span class="food-icon">🍽️</span>

                <h2>Better Food</h2>
                <h2>Happier You!</h2>

                <div class="orange-underline"></div>

            </div>

            <!-- BURGER IMAGE AT BOTTOM LEFT -->
            <div class="burger-art">
                <img
                    src="<%= request.getContextPath() %>/assets/cravekart_burger_fries_reference.png"
                    alt="Burger and fries">
            </div>

        </aside>


        <!-- RIGHT PROFILE CONTENT -->
        <section class="profile-content">

            <div class="form-top">

                <span class="small-label">
                    ACCOUNT SETTINGS
                </span>

                <h2>Personal Information</h2>

                <p>
                    Update your details and manage your account.
                </p>

            </div>


            <% if ("success".equals(updated)) { %>

                <div class="success-message">
                    ✓ Profile updated successfully!
                </div>

            <% } %>


            <% if (error != null) { %>

                <div class="error-message">
                    <%= error %>
                </div>

            <% } %>


            <!-- PROFILE FORM -->
            <form action="<%= request.getContextPath() %>/ProfileServlet"
                  method="post">

                <div class="form-group">

                    <label>👤 Full Name</label>

                    <input type="text"
                           name="name"
                           value="<%= user.getName() == null ? "" : user.getName() %>"
                           required>

                </div>


                <div class="form-group">

                    <label>✉️ Email Address</label>

                    <input type="email"
                           name="email"
                           value="<%= user.getEmail() == null ? "" : user.getEmail() %>"
                           required>

                </div>


                <div class="form-group">

                    <label>📍 Delivery Address</label>

                    <textarea name="address"
                              rows="3"
                              required><%= user.getAddress() == null ? "" : user.getAddress() %></textarea>

                </div>


                <div class="form-group">

                    <label>🛡️ Account Role</label>

                    <input type="text"
                           value="<%= user.getRole() == null ? "" : user.getRole() %>"
                           readonly>

                </div>


                <div class="form-group">

                    <label>📅 Account Created</label>

                    <input type="text"
                           value="<%= user.getCreatedDate() == null ? "" : user.getCreatedDate() %>"
                           readonly>

                </div>


                <!-- BUTTONS -->
                <div class="button-group">

                    <button type="submit" class="save-btn">
                        ✓ Save Changes
                    </button>

                    <a href="<%= request.getContextPath() %>/logout"
                       class="logout-btn">
                        ↪ Logout
                    </a>

                </div>

            </form>


         

        </section>

    </section>

</main>

</body>
</html>

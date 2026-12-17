<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User" %>

<%!
    public String esc(String v) {
        if (v == null) return "";
        return v.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;");
    }
%>

<%
    User admin = (User) request.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect(request.getContextPath() + "/admin/settings");
        return;
    }

    String ctx = request.getContextPath();
    String name = admin.getName() == null ? "" : admin.getName();
    String initial = name.isEmpty() ? "A" : name.substring(0, 1).toUpperCase();

    String msg = request.getParameter("msg");
    String text = "";
    boolean success = false;

    if ("profileSaved".equals(msg)) { text = "Profile updated."; success = true; }
    else if ("passwordSaved".equals(msg)) { text = "Password changed."; success = true; }
    else if ("empty".equals(msg)) { text = "Name and email are required."; }
    else if ("phone".equals(msg)) { text = "Phone number must be 10 digits."; }
    else if ("emailTaken".equals(msg)) { text = "That email is already registered."; }
    else if ("wrongPassword".equals(msg)) { text = "Current password is incorrect."; }
    else if ("short".equals(msg)) { text = "New password needs at least 8 characters."; }
    else if ("mismatch".equals(msg)) { text = "New passwords do not match."; }
    else if ("failed".equals(msg)) { text = "Update failed. Check the Eclipse console."; }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CraveKart - Settings</title>
    <link rel="stylesheet" href="<%= ctx %>/AdminCustomer.css">
    <style>
        .settings-wrap { max-width: 1050px; margin: 0 auto; }

        .banner {
            display: flex; align-items: center; gap: 20px;
            padding: 26px 30px; margin-bottom: 24px;
            border-radius: 16px; color: white;
            background: linear-gradient(120deg, #f15a24, #ff9a56);
            box-shadow: 0 10px 25px rgba(241,90,36,0.25);
        }
        .banner-avatar {
            width: 72px; height: 72px; flex-shrink: 0;
            border-radius: 50%; background: white; color: #f15a24;
            display: flex; align-items: center; justify-content: center;
            font-size: 30px; font-weight: bold;
        }
        .banner h2 { font-size: 22px; }
        .banner p { font-size: 14px; margin-top: 3px; overflow-wrap: anywhere; }
        .badge {
            display: inline-block; margin-top: 8px; padding: 4px 12px;
            border-radius: 20px; font-size: 12px; font-weight: 600;
            background: rgba(255,255,255,0.22);
        }

        .settings-grid {
            display: grid; gap: 24px;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        }
        .card {
            background: white; border-radius: 16px; padding: 28px;
            box-shadow: 0 4px 18px rgba(37,34,49,0.07);
            display: flex; flex-direction: column;
        }
        .card-head {
            display: flex; align-items: center; gap: 14px;
            padding-bottom: 18px; margin-bottom: 22px;
            border-bottom: 1px solid #eeeaf2;
        }
        .card-icon {
            width: 46px; height: 46px; border-radius: 12px; background: #fff4ed;
            display: flex; align-items: center; justify-content: center;
            font-size: 22px;
        }
        .card-head h3 { font-size: 18px; }
        .card-head p { font-size: 13px; color: #85808f; }

        .card form { flex: 1; display: flex; flex-direction: column; }
        .card .form-group input { background: #fbfafc; }
        .card .form-group input:focus {
            background: white;
            box-shadow: 0 0 0 3px rgba(241,90,36,0.12);
        }
        .card .save-btn { width: 100%; padding: 13px; margin-top: auto; }
        .card .save-btn:hover { background: #d94b1b; }

        .show-pass {
            display: flex; align-items: center; gap: 8px;
            margin-bottom: 18px; font-size: 13px; color: #746d7d; cursor: pointer;
        }

        .alert { padding: 13px 18px; border-radius: 10px; margin-bottom: 20px; font-weight: 600; }
        .alert.ok { background: #e0f2ee; color: #16866e; }
        .alert.error { background: #ffe6e3; color: #d94338; }
    </style>
</head>
<body>

<div class="admin-container">

    <aside class="sidebar">
        <div class="logo">
            <div class="logo-icon">🛍</div>
            <div>
                <h2>Crave<span>Kart</span></h2>
                <p>Admin Panel</p>
            </div>
        </div>

        <nav class="menu">
            <a href="<%= ctx %>/super-admin"><span>⌂</span> Dashboard</a>
            <a href="<%= ctx %>/super-admin"><span>▣</span> Restaurants</a>
            <a href="<%= ctx %>/admin/menu"><span>🍴</span> Menu Items</a>
            <a href="<%= ctx %>/admin/orders"><span>🛒</span> Orders</a>
            <a href="<%= ctx %>/admin/customers"><span>♟</span> Customers</a>
            <a href="<%= ctx %>/admin/settings" class="active"><span>⚙</span> Settings</a>
        </nav>

        <div class="food-message">
            <div class="food-image">🍲</div>
            <h2>Good Food<br>Good Mood!</h2>
        </div>

        <a href="<%= ctx %>/logout" class="logout">⇥ Logout</a>
    </aside>

    <main class="main-content">

        <header class="topbar">
            <h3>Welcome, <span>Super Admin!</span></h3>
            <div class="admin-info">
                <span>👑 Super Admin</span>
                <div class="profile">👤</div>
            </div>
        </header>

        <section class="content-area">
            <div class="settings-wrap">

                <div class="page-heading">
                    <h1>Settings</h1>
                    <p>Manage your profile and password.</p>
                </div>

                <% if (!text.isEmpty()) { %>
                    <div class="alert <%= success ? "ok" : "error" %>"><%= text %></div>
                <% } %>

                <div class="banner">
                    <div class="banner-avatar"><%= esc(initial) %></div>
                    <div>
                        <h2><%= esc(name) %></h2>
                        <p><%= esc(admin.getEmail()) %></p>
                        <span class="badge">👑 Super Admin</span>
                    </div>
                </div>

                <div class="settings-grid">

                    <div class="card">
                        <div class="card-head">
                            <div class="card-icon">👤</div>
                            <div>
                                <h3>My Profile</h3>
                                <p>Update your personal details</p>
                            </div>
                        </div>

                        <form action="<%= ctx %>/admin/settings" method="post">
                            <input type="hidden" name="action" value="profile">
                            <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">

                            <div class="form-group">
                                <label>Name</label>
                                <input type="text" name="name" value="<%= esc(name) %>" required>
                            </div>
                            <div class="form-group">
                                <label>Email</label>
                                <input type="email" name="email" value="<%= esc(admin.getEmail()) %>" required>
                            </div>
                            <div class="form-group">
                                <label>Phone</label>
                                <input type="tel" name="phone" value="<%= esc(admin.getPhone()) %>"
                                       maxlength="10" placeholder="10-digit mobile number">
                            </div>

                            <button type="submit" class="save-btn">Save Profile</button>
                        </form>
                    </div>

                    <div class="card">
                        <div class="card-head">
                            <div class="card-icon">🔒</div>
                            <div>
                                <h3>Change Password</h3>
                                <p>Use at least 8 characters</p>
                            </div>
                        </div>

                        <form action="<%= ctx %>/admin/settings" method="post">
                            <input type="hidden" name="action" value="password">
                            <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">

                            <div class="form-group">
                                <label>Current Password</label>
                                <input type="password" class="pass" name="currentPassword"
                                       placeholder="Enter current password" required>
                            </div>
                            <div class="form-group">
                                <label>New Password</label>
                                <input type="password" class="pass" name="newPassword"
                                       placeholder="Enter new password" minlength="8" required>
                            </div>
                            <div class="form-group">
                                <label>Confirm New Password</label>
                                <input type="password" class="pass" name="confirmPassword"
                                       placeholder="Re-enter new password" minlength="8" required>
                            </div>

                            <label class="show-pass">
                                <input type="checkbox" id="showPass"> Show passwords
                            </label>

                            <button type="submit" class="save-btn">Change Password</button>
                        </form>
                    </div>

                </div>
            </div>
        </section>
    </main>
</div>

<script>
    document.getElementById("showPass").addEventListener("change", function () {
        const type = this.checked ? "text" : "password";
        document.querySelectorAll(".pass").forEach(function (input) {
            input.type = type;
        });
    });
</script>

</body>
</html>
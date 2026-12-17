
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.User" %>

<%!
    public String escapeHtml(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    List<User> allUsers =
        (List<User>) request.getAttribute("allUsers");

    if (allUsers == null) {
        allUsers = new java.util.ArrayList<>();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Users - CraveKart</title>

    <link rel="stylesheet"
        href="<%= request.getContextPath() %>/ManageUsers.css">
</head>

<body>

<div class="dashboard">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <h2 class="logo">Crave<span>Kart</span></h2>

        <p class="menu-heading">MAIN MENU</p>

        <a href="<%= request.getContextPath() %>/super-admin">
            <span>▦</span> Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/super-admin">
            <span>▣</span> Restaurants
        </a>

        <a href="<%= request.getContextPath() %>/admin/menu">
            <span>🍴</span> Menu Items
        </a>

        <a href="<%= request.getContextPath() %>/admin/orders">
            <span>📦</span> Orders
        </a>

        <a href="<%= request.getContextPath() %>/admin/customers">
            <span>♟</span> Customers
        </a>

        <a href="<%= request.getContextPath() %>/admin/users"
           class="active">
            <span>👥</span> Manage Users
        </a>

        <a href="<%= request.getContextPath() %>/logout">
            <span>↪</span> Logout
        </a>

    </aside>

    <!-- MAIN CONTENT -->
    <main class="main-content">

        <div class="topbar">
            <div>
                <h2>Manage Users</h2>
                <p>Manage all registered CraveKart users</p>
            </div>

            <div class="admin-label">
                Super Admin
            </div>
        </div>

        <!-- SUMMARY -->
        <section class="summary-card">
            <div>
                <p>Total Registered Users</p>
                <h1><%= allUsers.size() %></h1>
            </div>
            <div class="summary-icon">👥</div>
        </section>

        <!-- USER TABLE -->
        <section class="table-section">

            <div class="table-heading">
                <div>
                    <h2>All Users</h2>
                    <p>Customers, Restaurant Admins and Super Admins</p>
                </div>

                <input type="text"
                    id="searchInput"
                    placeholder="Search users..."
                    onkeyup="searchUsers()">
            </div>

            <div class="table-container">

                <table id="usersTable">

                    <thead>
                        <tr>
                            <th>User ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone Number</th>
                            <th>Role</th>
                            <th>Actions</th>
                        </tr>
                    </thead>

                    <tbody>

                    <% for (User user : allUsers) {
                        String name = user.getName() == null ? "" : user.getName();
                        String email = user.getEmail() == null ? "" : user.getEmail();
                        String phone = user.getPhone() == null ? "" : user.getPhone();
                        String role = user.getRole() == null ? "Not Assigned" : user.getRole();
                        boolean isSuperAdmin =
                            "SUPER_ADMIN".equalsIgnoreCase(role.trim());
                    %>

                        <tr>
                            <td><%= user.getUserId() %></td>

                            <td><%= escapeHtml(name) %></td>

                            <td><%= escapeHtml(email) %></td>

                            <td><%= escapeHtml(phone) %></td>

                            <td>
                                <span class="role-badge">
                                    <%= escapeHtml(role) %>
                                </span>
                            </td>

                            <td class="actions">

                                <button type="button"
                                    class="action-btn view-btn"
                                    data-id="<%= user.getUserId() %>"
                                    data-name="<%= escapeHtml(name) %>"
                                    data-email="<%= escapeHtml(email) %>"
                                    data-phone="<%= escapeHtml(phone) %>"
                                    data-role="<%= escapeHtml(role) %>"
                                    onclick="viewUser(this)">
                                    View
                                </button>

                                <% if (!isSuperAdmin) { %>

                                    <button type="button"
                                        class="action-btn edit-btn"
                                        data-id="<%= user.getUserId() %>"
                                        data-name="<%= escapeHtml(name) %>"
                                        data-email="<%= escapeHtml(email) %>"
                                        data-phone="<%= escapeHtml(phone) %>"
                                        onclick="editUser(this)">
                                        Edit
                                    </button>

                                    <form method="post"
                                        action="<%= request.getContextPath() %>/admin/users"
                                        class="delete-form"
                                        onsubmit="return confirm('Are you sure you want to delete this user?');">

                                        <input type="hidden"
                                            name="action" value="delete">

                                        <input type="hidden"
                                            name="userid"
                                            value="<%= user.getUserId() %>">

                                        <button type="submit"
                                            class="action-btn delete-btn">
                                            Delete
                                        </button>

                                    </form>

                                <% } else { %>

                                    <span class="protected-label">
                                        Protected
                                    </span>

                                <% } %>

                            </td>
                        </tr>

                    <% } %>

                    </tbody>
                </table>

                <p id="noResults" class="no-results">
                    No users found.
                </p>

            </div>
        </section>

    </main>
</div>


<!-- VIEW MODAL -->
<div id="viewModal" class="modal">

    <div class="modal-content">

        <span class="close-btn" onclick="closeModal('viewModal')">
            &times;
        </span>

        <h2>User Details</h2>

        <div class="detail-row">
            <strong>User ID:</strong>
            <span id="viewId"></span>
        </div>

        <div class="detail-row">
            <strong>Name:</strong>
            <span id="viewName"></span>
        </div>

        <div class="detail-row">
            <strong>Email:</strong>
            <span id="viewEmail"></span>
        </div>

        <div class="detail-row">
            <strong>Phone:</strong>
            <span id="viewPhone"></span>
        </div>

        <div class="detail-row">
            <strong>Role:</strong>
            <span id="viewRole"></span>
        </div>

        <button type="button" class="modal-btn"
            onclick="closeModal('viewModal')">
            Close
        </button>

    </div>
</div>


<!-- EDIT MODAL -->
<div id="editModal" class="modal">

    <div class="modal-content">

        <span class="close-btn" onclick="closeModal('editModal')">
            &times;
        </span>

        <h2>Edit User</h2>

        <form method="post"
            action="<%= request.getContextPath() %>/admin/users">

            <input type="hidden" name="action" value="edit">

            <input type="hidden" name="userid" id="editId">

            <label>Name</label>
            <input type="text" name="name" id="editName" required>

            <label>Email</label>
            <input type="email" name="email" id="editEmail" required>

            <label>Phone Number</label>
            <input type="text" name="phone" id="editPhone">

            <p class="role-note">
                User role cannot be changed from this page.
            </p>

            <button type="submit" class="modal-btn">
                Save Changes
            </button>

        </form>

    </div>
</div>


<script>

function searchUsers() {

    let input = document.getElementById("searchInput")
        .value.toLowerCase();

    let rows = document.querySelectorAll("#usersTable tbody tr");
    let count = 0;

    rows.forEach(function(row) {

        let text = row.innerText.toLowerCase();

        if (text.includes(input)) {
            row.style.display = "";
            count++;
        } else {
            row.style.display = "none";
        }

    });

    document.getElementById("noResults").style.display =
        count === 0 ? "block" : "none";
}


function viewUser(button) {

    document.getElementById("viewId").textContent =
        button.dataset.id;

    document.getElementById("viewName").textContent =
        button.dataset.name;

    document.getElementById("viewEmail").textContent =
        button.dataset.email;

    document.getElementById("viewPhone").textContent =
        button.dataset.phone;

    document.getElementById("viewRole").textContent =
        button.dataset.role;

    document.getElementById("viewModal").style.display = "flex";
}


function editUser(button) {

    document.getElementById("editId").value =
        button.dataset.id;

    document.getElementById("editName").value =
        button.dataset.name;

    document.getElementById("editEmail").value =
        button.dataset.email;

    document.getElementById("editPhone").value =
        button.dataset.phone;

    document.getElementById("editModal").style.display = "flex";
}


function closeModal(modalId) {
    document.getElementById(modalId).style.display = "none";
}


window.onclick = function(event) {

    if (event.target.classList.contains("modal")) {
        event.target.style.display = "none";
    }

};

</script>

</body>
</html>

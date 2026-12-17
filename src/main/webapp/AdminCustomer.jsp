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
    List<User> customers =
        (List<User>) request.getAttribute("customers");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CraveKart - Manage Customers</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/AdminCustomer.css">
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

            <a href="<%= request.getContextPath() %>/super-admin">
                <span>⌂</span> Dashboard
            </a>

            <a href="<%= request.getContextPath() %>/super-admin">
                <span>▣</span> Restaurants
            </a>

            <a href="<%= request.getContextPath() %>/admin/menu">
                <span>🍴</span> Menu Items
            </a>

            <a href="<%= request.getContextPath() %>/admin/orders">
                <span>🛒</span> Orders
            </a>

            <a href="<%= request.getContextPath() %>/admin/customers"
               class="active">
                <span>♟</span> Customers
            </a>

            <a href="#"><span>🛵</span> Delivery Partners</a>
            <a href="#"><span>♟</span> Manage Users</a>
            <a href="#"><span>▥</span> Reports</a>
            <a href="#"><span>⚙</span> Settings</a>

        </nav>

        <div class="food-message">
            <div class="food-image">🍲</div>
            <h2>Good Food<br>Good Mood!</h2>
        </div>

        <a href="<%= request.getContextPath() %>/logout"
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

            <div class="page-heading">
                <div>
                    <h1>Manage Customers</h1>
                    <p>View and manage registered CraveKart customers.</p>
                </div>
            </div>


            <div class="customer-container">

                <div class="customer-summary">
                    <div>
                        <h3>Total Customers</h3>
                        <p><%= customers == null ? 0 : customers.size() %></p>
                    </div>
                    <div class="summary-icon">👥</div>
                </div>


                <div class="search-section">

                    <input type="text"
                           id="customerSearch"
                           placeholder="🔍 Search by customer ID, name or email...">

                </div>


                <div class="table-wrapper">

                    <table id="customerTable">

                        <thead>
                            <tr>
                                <th>Customer ID</th>
                                <th>Customer Name</th>
                                <th>Email</th>
                                <th>Phone Number</th>
                                <th>Actions</th>
                            </tr>
                        </thead>

                        <tbody>

                        <%
                            if (customers != null && !customers.isEmpty()) {

                                for (User customer : customers) {
                        %>

                            <tr>

                                <td>#<%= customer.getUserId() %></td>

                                <td>
                                    <div class="customer-name">
                                        <div class="avatar">
                                            <%= escapeHtml(
                                                customer.getName() == null
                                                || customer.getName().isEmpty()
                                                ? "C"
                                                : customer.getName()
                                                    .substring(0, 1)
                                                    .toUpperCase()) %>
                                        </div>

                                        <%= escapeHtml(customer.getName()) %>
                                    </div>
                                </td>

                                <td><%= escapeHtml(customer.getEmail()) %></td>

                                <td>
                                    <%= escapeHtml(
                                        customer.getPhone() == null
                                        || customer.getPhone().isEmpty()
                                        ? "-"
                                        : customer.getPhone()) %>
                                </td>

                                <td>
                                    <div class="action-buttons">

                                        <button type="button"
                                                class="view-btn"
                                                onclick="viewCustomer(this)"
                                                data-id="<%= customer.getUserId() %>"
                                                data-name="<%= escapeHtml(customer.getName()) %>"
                                                data-email="<%= escapeHtml(customer.getEmail()) %>"
                                                data-phone="<%= escapeHtml(customer.getPhone()) %>">
                                            View
                                        </button>

                                        <button type="button"
                                                class="edit-btn"
                                                onclick="editCustomer(this)"
                                                data-id="<%= customer.getUserId() %>"
                                                data-name="<%= escapeHtml(customer.getName()) %>"
                                                data-email="<%= escapeHtml(customer.getEmail()) %>"
                                                data-phone="<%= escapeHtml(customer.getPhone()) %>">
                                            Edit
                                        </button>

                                        <form action="<%= request.getContextPath() %>/admin/customers"
                                              method="post"
                                              onsubmit="return confirm('Are you sure you want to delete this customer?');">

                                            <input type="hidden"
                                                   name="action"
                                                   value="delete">

                                            <input type="hidden"
                                                   name="userid"
                                                   value="<%= customer.getUserId() %>">

                                            <button type="submit"
                                                    class="delete-btn">
                                                Delete
                                            </button>

                                        </form>

                                    </div>
                                </td>

                            </tr>

                        <%
                                }

                            } else {
                        %>

                            <tr>
                                <td colspan="5" class="empty-message">
                                    <h2>👥 No Customers Found</h2>
                                    <p>Registered customers will appear here.</p>
                                </td>
                            </tr>

                        <%
                            }
                        %>

                        </tbody>

                    </table>

                </div>

            </div>

        </section>

    </main>

</div>


<!-- VIEW CUSTOMER POPUP -->
<div class="modal" id="viewModal">

    <div class="modal-content">

        <button class="close-btn"
                type="button"
                onclick="closeModal('viewModal')">×</button>

        <h2>Customer Details</h2>

        <div class="detail-row">
            <strong>Customer ID:</strong>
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

        <button type="button"
                class="close-action"
                onclick="closeModal('viewModal')">
            Close
        </button>

    </div>

</div>


<!-- EDIT CUSTOMER POPUP -->
<div class="modal" id="editModal">

    <div class="modal-content">

        <button class="close-btn"
                type="button"
                onclick="closeModal('editModal')">×</button>

        <h2>Edit Customer</h2>

        <form action="<%= request.getContextPath() %>/admin/customers"
              method="post">

            <input type="hidden" name="action" value="edit">

            <input type="hidden"
                   name="userid"
                   id="editId">

            <div class="form-group">
                <label>Customer Name</label>
                <input type="text"
                       name="name"
                       id="editName"
                       required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email"
                       name="email"
                       id="editEmail"
                       required>
            </div>

            <div class="form-group">
                <label>Phone Number</label>
                <input type="tel"
                       name="phone"
                       id="editPhone"
                       maxlength="15">
            </div>

            <div class="modal-actions">

                <button type="button"
                        class="cancel-btn"
                        onclick="closeModal('editModal')">
                    Cancel
                </button>

                <button type="submit"
                        class="save-btn">
                    Save Changes
                </button>

            </div>

        </form>

    </div>

</div>


<script>

    const searchInput =
        document.getElementById("customerSearch");

    searchInput.addEventListener("input", function() {

        const searchValue = this.value.toLowerCase();

        const rows =
            document.querySelectorAll("#customerTable tbody tr");

        rows.forEach(function(row) {

            const rowText = row.innerText.toLowerCase();

            row.style.display =
                rowText.includes(searchValue) ? "" : "none";

        });

    });


    function viewCustomer(button) {

        document.getElementById("viewId").textContent =
            button.dataset.id;

        document.getElementById("viewName").textContent =
            button.dataset.name;

        document.getElementById("viewEmail").textContent =
            button.dataset.email;

        document.getElementById("viewPhone").textContent =
            button.dataset.phone || "-";

        document.getElementById("viewModal").style.display = "flex";
    }


    function editCustomer(button) {

        document.getElementById("editId").value =
            button.dataset.id;

        document.getElementById("editName").value =
            button.dataset.name;

        document.getElementById("editEmail").value =
            button.dataset.email;

        document.getElementById("editPhone").value =
            button.dataset.phone || "";

        document.getElementById("editModal").style.display = "flex";
    }


    function closeModal(modalId) {

        document.getElementById(modalId).style.display = "none";
    }


    window.addEventListener("click", function(event) {

        if (event.target.classList.contains("modal")) {
            event.target.style.display = "none";
        }

    });

</script>

</body>
</html>
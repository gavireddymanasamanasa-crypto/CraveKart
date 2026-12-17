
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="com.tap.daoimp.MenuDAOImp,com.tap.model.Menu" %>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>CraveKart - Your Cart</title>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@700;800&display=swap" rel="stylesheet">

<style>

/* GENERAL STYLES */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'DM Sans', sans-serif;
}

body {
    background: #FAF3EB;
    color: #292522;
}

/* NAVIGATION BAR */

header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 7%;
    background: white;
    box-shadow: 0 3px 15px rgba(0,0,0,0.06);
    position: sticky;
    top: 0;
    z-index: 100;
}

.logo {
    display: flex;
    align-items: center;
    gap: 10px;
    font-size: 28px;
    font-weight: 800;
    color: #f15a24;
    text-decoration: none;
    cursor: pointer;
}

.logo-icon {
    width: 46px;
    height: 46px;
    flex-shrink: 0;
    filter: drop-shadow(0 4px 8px rgba(241,90,36,0.35));
}

.logo-text {
    letter-spacing: -0.5px;
}

.logo-text span {
    color: #292522;
}

nav {
    display: flex;
    align-items: center;
    gap: 28px;
}

nav a {
    text-decoration: none;
    color: #333;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
}

nav a:hover,
nav a.active {
    color: #f15a24;
}

/* PAGE HEADING */

.cart-hero {
    text-align: center;
    padding: 48px 8% 25px;
}

.cart-hero h1 {
    font-family: 'Playfair Display', serif;
    font-size: 42px;
    margin-bottom: 12px;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 15px;
}

.cart-icon {
    font-size: 42px;
}

.cart-hero h1 span {
    color: #f15a24;
}

.cart-hero p {
    color: #777;
    line-height: 1.7;
    font-size: 16px;
}

/* CART LAYOUT */

.cart-section {
    display: flex;
    align-items: flex-start;
    gap: 30px;
    padding: 20px 8% 55px;
}

.cart-items {
    flex: 1;
    min-width: 0;
}

/* CART ITEM */

.cart-item {
    display: flex;
    align-items: center;
    gap: 20px;
    background: white;
    border-radius: 15px;
    padding: 16px;
    margin-bottom: 18px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
}

.cart-item img {
    width: 110px;
    height: 110px;
    border-radius: 12px;
    object-fit: cover;
    flex-shrink: 0;
}

.item-details {
    flex: 1;
    min-width: 0;
}

.item-details h3 {
    font-size: 19px;
    margin-bottom: 6px;
}

.item-details p {
    color: #777;
    font-size: 14px;
    line-height: 1.5;
    margin-bottom: 8px;
}

.item-price {
    color: #f15a24;
    font-size: 18px;
    font-weight: 800;
}

/* QUANTITY BUTTONS */

.qty-box {
    display: flex;
    align-items: center;
    gap: 12px;
}

.qty-form {
    margin: 0;
}

.qty-btn {
    width: 34px;
    height: 34px;
    border: none;
    border-radius: 50%;
    background: #ffe2d2;
    color: #f15a24;
    font-size: 20px;
    font-weight: 800;
    cursor: pointer;
    transition: 0.3s;
}

.qty-btn:hover {
    background: #f15a24;
    color: white;
}

.qty-number {
    min-width: 24px;
    text-align: center;
    font-size: 17px;
    font-weight: 700;
}

.item-total {
    min-width: 85px;
    text-align: right;
    font-size: 18px;
    font-weight: 800;
}

.remove-btn {
    background: none;
    border: none;
    color: #c62828;
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
    margin-top: 6px;
}

.remove-btn:hover {
    text-decoration: underline;
}

/* ADD MORE ITEMS */

.add-more-btn {
    display: block;
    width: 100%;
    text-align: center;
    text-decoration: none;
    background: white;
    color: #f15a24;
    border: 2px dashed #f15a24;
    padding: 14px;
    border-radius: 12px;
    font-weight: 700;
    font-size: 15px;
    transition: 0.3s;
}

.add-more-btn:hover {
    background: #f15a24;
    color: white;
}

/* EMPTY CART */

.empty-cart {
    text-align: center;
    background: white;
    padding: 40px 20px;
    border-radius: 15px;
    margin-bottom: 20px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
}

.empty-icon {
    font-size: 45px;
    margin-bottom: 12px;
}

.empty-cart h3 {
    margin-bottom: 10px;
}

.empty-cart p {
    color: #777;
}

/* ORDER SUMMARY */

.summary-card {
    width: 340px;
    flex-shrink: 0;
    background: #ffffff;
    border-radius: 18px;
    padding: 28px;
    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.07);
    border: 1px solid #f3dfd2;
    position: sticky;
    top: 100px;
}

.summary-card h2 {
    font-family: 'Playfair Display', serif;
    font-size: 25px;
    color: #333333;
    margin-bottom: 25px;
}

.summary-row {
    display: flex;
    justify-content: space-between;
    color: #555;
    font-size: 15px;
    margin-bottom: 14px;
}
/* DELIVERY NOTE BOX */

.delivery-note {
    background: #fff4ec;
    color: #c94d20;
    border: 1px solid #f8d5c2;
    border-radius: 10px;
    padding: 14px 12px;
    margin: 18px 0;
    font-size: 14px;
    line-height: 1.6;
    text-align: center;
}
.summary-total {
    display: flex;
    justify-content: space-between;
    font-size: 19px;
    font-weight: 800;
    border-top: 1px solid #eee;
    padding-top: 16px;
    margin-top: 6px;
}

.summary-total span:last-child {
    color: #f15a24;
}

.checkout-btn {
    width: 100%;
    background: #f15a24;
    color: white;
    border: none;
    padding: 13px;
    border-radius: 8px;
    margin-top: 20px;
    cursor: pointer;
    font-size: 15px;
    font-weight: 700;
    transition: 0.3s;
}

.checkout-btn:hover {
    background: #d94716;
}

/* FOOTER */

footer {
    background: #292522;
    color: white;
    text-align: center;
    padding: 22px;
    margin-top: 25px;
}

/* RESPONSIVE DESIGN */

@media (max-width: 900px) {

    .cart-section {
        flex-direction: column;
    }

    .summary-card {
        width: 100%;
        position: static;
    }

    header {
        padding: 18px 5%;
    }

    nav {
        gap: 17px;
    }

}

@media (max-width: 650px) {

    header {
        flex-direction: column;
        gap: 18px;
    }

    nav {
        flex-wrap: wrap;
        justify-content: center;
        gap: 15px;
    }

    nav a {
        font-size: 14px;
    }

    .cart-hero h1 {
    font-size: 34px;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 15px;
}
    .cart-section {
        padding-left: 6%;
        padding-right: 6%;
    }

    .cart-item {
        flex-wrap: wrap;
    }

    .item-total {
        text-align: left;
    }

}

</style>

</head>

<body>

<!-- NAVIGATION BAR -->

<header>

    <a href="index.html" class="logo">

        <svg class="logo-icon" viewBox="0 0 64 64"
             xmlns="http://www.w3.org/2000/svg" aria-hidden="true">

            <defs>
                <linearGradient id="logoGrad" x1="0" y1="0" x2="1" y2="1">
                    <stop offset="0%" stop-color="#ffb347"/>
                    <stop offset="100%" stop-color="#f15a24"/>
                </linearGradient>
            </defs>

            <circle cx="32" cy="32" r="30" fill="url(#logoGrad)"/>

            <path d="M20 26h24l-2.5 20a3 3 0 0 1-3 2.6H25.5a3 3 0 0 1-3-2.6L20 26z"
                  fill="white"/>

            <path d="M25 26v-3a7 7 0 0 1 14 0v3"
                  fill="none" stroke="white"
                  stroke-width="3" stroke-linecap="round"/>

            <path d="M32 32c3 3.2 4.2 5 4.2 7.2a4.2 4.2 0 0 1-8.4 0c0-1.2.5-2 1.4-3 .3 1 .9 1.6 1.7 1.8-.4-2 .2-4 1.1-6z"
                  fill="#f15a24"/>

        </svg>

        <span class="logo-text">Crave<span>Kart</span>.</span>

    </a>

    <nav>

        <a href="${pageContext.request.contextPath}/callRestaurantServlet">
        Home
    </a>
        <a href="login.html">Login</a>
        <a href="signup.html">Sign Up</a>
       <a href="${pageContext.request.contextPath}/CartServlet" class="active">
        Cart 🛒
    </a>
    <a href="${pageContext.request.contextPath}/OrdersServlet">
    Orders 📦
</a>
        <a href="<%= request.getContextPath() %>/ProfileServlet">
    Profile
</a>
       <a href="${pageContext.request.contextPath}/callRestaurantServlet">
        Menu
    </a>
    </nav>

</header>

<!-- PAGE HEADING -->

<section class="cart-hero">

    <h1>
        <span class="cart-icon">🛒</span>
        Your <span>Cart</span>
    </h1>

    <p>Review your items, change the quantity and place your order.</p>

</section>

<!-- CART CONTENT -->

<%
    Cart cart = (Cart) session.getAttribute("cart");
    MenuDAOImp menudao = new MenuDAOImp();

    double subtotal = 0.0;
    double deliveryFee = 40.0;

    boolean hasItems = cart != null
            && cart.getItems() != null
            && !cart.getItems().isEmpty();

    if (hasItems) {
        for (CartItem cartitem : cart.getItems().values()) {
            subtotal += cartitem.getPrice() * cartitem.getQuantity();
        }
    }

    double grandTotal = subtotal + deliveryFee;
%>

<section class="cart-section">

    <!-- LEFT SIDE: CART ITEMS -->

    <div class="cart-items">

        <% if (hasItems) {
            for (CartItem cartitem : cart.getItems().values()) {
                Menu menu = menudao.getMenu(cartitem.getMenuId());
        %>

        <div class="cart-item">

            <img src="<%= menu.getImagePath() %>"
                 alt="<%= cartitem.getItemname() %>">

            <div class="item-details">

                <h3><%= cartitem.getItemname() %></h3>

                <span class="item-price">
                    ₹<%= cartitem.getPrice() %>
                </span>

            </div>

            <div class="qty-box">

                <!-- DECREASE -->

                <form class="qty-form" action="CartServlet" method="post">

                    <input type="hidden" name="menuId"
                           value="<%= cartitem.getMenuId() %>">

                    <input type="hidden" name="restaurantid"
                           value="<%= cartitem.getRestaurantid() %>">

                    <input type="hidden" name="action" value="update">

                    <input type="hidden" name="quantity"
                           value="<%= cartitem.getQuantity() - 1 %>">

                    <button type="submit" class="qty-btn"
                            <%= cartitem.getQuantity() <= 1 ? "disabled" : "" %>>
                        −
                    </button>

                </form>

                <span class="qty-number">
                    <%= cartitem.getQuantity() %>
                </span>

                <!-- INCREASE -->

                <form class="qty-form" action="CartServlet" method="post">

                    <input type="hidden" name="menuId"
                           value="<%= cartitem.getMenuId() %>">

                    <input type="hidden" name="restaurantid"
                           value="<%= cartitem.getRestaurantid() %>">

                    <input type="hidden" name="action" value="update">

                    <input type="hidden" name="quantity"
                           value="<%= cartitem.getQuantity() + 1 %>">

                    <button type="submit" class="qty-btn">+</button>

                </form>

            </div>

            <div>

                <div class="item-total">
                    ₹<%= cartitem.getPrice() * cartitem.getQuantity() %>
                </div>

                <!-- REMOVE -->

                <form action="CartServlet" method="post">

                    <input type="hidden" name="menuId"
                           value="<%= cartitem.getMenuId() %>">

                    <input type="hidden" name="restaurantid"
                           value="<%= cartitem.getRestaurantid() %>">

                    <input type="hidden" name="action" value="delete">

                    <button type="submit" class="remove-btn">
                        Remove
                    </button>

                </form>

            </div>

        </div>

        <% 
            }
        } else {
        %>

        <!-- EMPTY CART MESSAGE -->

        <div class="empty-cart">

            <div class="empty-icon">🛒</div>

            <h3>Your cart is empty</h3>

            <p>No items available in your cart.
               Add some delicious food from our menu.</p>

        </div>

        <%
        }
        %>

        <!-- ADD MORE ITEMS -->

        <a href="menu?restaurantid=<%=session.getAttribute("restaurantid")%>" class="add-more-btn">
            + Add More Items
        </a>

    </div>

    <!-- RIGHT SIDE: ORDER SUMMARY -->

<aside class="summary-card">

    <h2>Order Summary</h2>

    <div class="summary-row">
        <span>Delivery Charges</span>
        <span>₹<%= hasItems ? deliveryFee : 0.0 %></span>
    </div>

    <div class="summary-row">
        <span>Total Quantity</span>
        <span><%= hasItems ? cart.getItems().values().stream()
                                      .mapToInt(item -> item.getQuantity())
                                      .sum() : 0 %></span>
    </div>

    <div class="summary-row">
        <span>Items Subtotal</span>
        <span>₹<%= subtotal %></span>
    </div>

    <div class="summary-divider"></div>

    <div class="summary-total">
        <span>Cart Total</span>
        <span>₹<%= hasItems ? grandTotal : 0.0 %></span>
    </div>

    <p class="delivery-note">
        🎉 Enjoy your delicious meal with CraveKart!
    </p>

    <% if (hasItems) { %>
        <a href="checkout.jsp" class="checkout-btn"
           style="display:block; text-align:center; text-decoration:none;">
            Proceed to Checkout →
        </a>
    <% } %>

</aside>

</section>
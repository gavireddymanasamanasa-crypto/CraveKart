<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.List,com.tap.model.Menu" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CraveKart - Menu</title>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@700;800&display=swap" rel="stylesheet">

<style>

/* ===================== GENERAL STYLES ===================== */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'DM Sans', sans-serif;
}

body {
    background: #fffaf5;
    color: #292522;
}

/* ===================== NAVIGATION BAR ===================== */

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

/* LOGO */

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


/* SIGNUP SECTION */

#signup {
    display: none;
    width: 100%;
    min-height: 650px;
    padding: 45px 6%;
}

#signup.active {
    display: flex !important;
}

.signup-overlay {
    width: 100%;
    min-height: 620px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 45px;
    padding: 40px 5%;

    background:
        linear-gradient(
            90deg,
            rgba(25,12,5,0.88),
            rgba(25,12,5,0.60),
            rgba(25,12,5,0.30)
        ),
        url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1800&auto=format&fit=crop');

    background-size: cover;
    background-position: center;
    border-radius: 18px;
}

/* LEFT CONTENT */

.signup-left {
    flex: 1;
    max-width: 570px;
    color: white;
}

.signup-badge {
    display: inline-block;
    background: #f15a24;
    padding: 10px 18px;
    border-radius: 25px;
    color: white;
    font-weight: 700;
    margin-bottom: 22px;
}

.signup-left h1 {
    font-family: 'Playfair Display', serif;
    font-size: 48px;
    line-height: 1.2;
    color: white;
    margin-bottom: 20px;
}

.signup-left h1 span {
    color: #ffb347;
    font-family: 'Playfair Display', serif;
}

.signup-left p {
    color: #f1e6de;
    font-size: 16px;
    line-height: 1.8;
    margin-bottom: 25px;
}

.signup-features {
    display: flex;
    flex-direction: column;
    gap: 18px;
    color: white;
    font-weight: 600;
}

/* RIGHT FORM */

.signup-right {
    width: 100%;
    max-width: 450px;
    flex-shrink: 0;
}

.signup-card {
    background: white;
    padding: 30px;
    border-radius: 17px;
    width: 100%;
    box-shadow: 0 15px 40px rgba(0,0,0,0.25);
}

.signup-card h2 {
    font-family: 'Playfair Display', serif;
    font-size: 29px;
    text-align: center;
    color: #292522;
    margin-bottom: 8px;
}

.signup-subtitle {
    text-align: center;
    color: #888;
    font-size: 13px;
    margin-bottom: 20px;
}

.signup-group {
    margin-bottom: 13px;
}

.signup-group label {
    display: block;
    font-size: 13px;
    font-weight: 700;
    color: #39312c;
    margin-bottom: 6px;
}

.signup-group input,
.signup-group textarea,
.signup-group select {
    width: 100%;
    padding: 11px 13px;
    border: 1px solid #ddd;
    border-radius: 8px;
    outline: none;
    background: #fffdfb;
    font-size: 14px;
    color: #333;
}

.signup-group textarea {
    height: 65px;
    resize: vertical;
}

.signup-group input:focus,
.signup-group textarea:focus,
.signup-group select:focus {
    border-color: #f15a24;
    box-shadow: 0 0 0 3px rgba(241,90,36,0.10);
}

.signup-submit {
    width: 100%;
    padding: 13px;
    background: #f15a24;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
    margin-top: 7px;
}

.signup-submit:hover {
    background: #d94716;
}

.signup-login {
    text-align: center;
    font-size: 14px;
    margin-top: 17px;
    color: #333;
}

.signup-login a {
    color: #f15a24;
    font-weight: 700;
    cursor: pointer;
    text-decoration: none;
}

.signup-login a:hover {
    text-decoration: underline;
}

/* RESPONSIVE */

@media(max-width: 850px) {

    #signup {
        padding: 20px;
    }

    .signup-overlay {
        flex-direction: column;
        padding: 35px 20px;
    }

    .signup-left {
        text-align: center;
    }

    .signup-left h1 {
        font-size: 37px;
    }

    .signup-right {
        max-width: 500px;
    }

}

@media(max-width: 480px) {

    .signup-card {
        padding: 22px 17px;
    }

    .signup-left h1 {
        font-size: 31px;
    }

}


/* =====================================================
   HERO SECTION (DARK CARD + ROTATING FOOD PLATE)
===================================================== */

.hero-wrap {
    padding: 40px 8% 10px;
}

.hero {
    position: relative;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 40px;
    min-height: 480px;
    padding: 55px 56px;
    background: linear-gradient(135deg, #2b1f19 0%, #3a2418 55%, #2a1a12 100%);
    border: 1px solid rgba(255,255,255,0.06);
    border-radius: 32px;
    overflow: hidden;
}

/* orange glow behind the right box */
.hero::before {
    content: "";
    position: absolute;
    inset: 0;
    background: radial-gradient(circle at 78% 50%, rgba(241,90,36,0.28), transparent 55%);
    pointer-events: none;
}

.hero-content {
    position: relative;
    z-index: 2;
    flex: 1;
    max-width: 560px;
    color: white;
}

.hero-badge {
    display: inline-block;
    background: #f15a24;
    color: white;
    font-weight: 700;
    font-size: 14px;
    padding: 8px 18px;
    border-radius: 30px;
    margin-bottom: 22px;
}

.hero-content h1 {
    font-family: 'Playfair Display', serif;
    font-size: 54px;
    line-height: 1.15;
    margin-bottom: 18px;
    color: white;
}

.hero-content h1 span {
    color: #ffb347;
}

.hero-content p {
    color: #f1e6de;
    font-size: 17px;
    line-height: 1.8;
    margin-bottom: 30px;
}

.hero-stats {
    display: flex;
    gap: 40px;
    margin-top: 10px;
}

.hero-stats div h3 {
    font-size: 28px;
    color: #ffb347;
}

.hero-stats div p {
    font-size: 13px;
    margin: 0;
    color: #e7d9cf;
    line-height: 1.3;
}

/* RIGHT BOX WITH ROTATING PLATE */

.hero-visual {
    position: relative;
    z-index: 2;
    width: 470px;
    flex-shrink: 0;
}

.hero-card {
    position: relative;
    width: 100%;
    min-height: 340px;
    padding: 40px 34px;
    border-radius: 28px;
    background: linear-gradient(135deg, #f15a24 0%, #ff8a3d 100%);
    box-shadow: 0 25px 60px rgba(0,0,0,0.4);
    overflow: hidden;
    color: #ffffff;
}

.hero-card-text {
    position: relative;
    z-index: 2;
    max-width: 190px;
}

.hero-card-text h3 {
    font-family: 'Playfair Display', serif;
    font-size: 32px;
    line-height: 1.25;
    color: #ffffff;
}

.hero-card-text h3 em {
    display: block;
    font-weight: 400;
    font-style: italic;
}

.hero-card-text hr {
    width: 90px;
    border: none;
    height: 2px;
    background: rgba(255,255,255,0.75);
    margin: 18px 0;
}

.hero-card-text p {
    font-size: 15px;
    color: #fff3e8;
    margin: 0;
}

.plate {
    position: absolute;
    right: -70px;
    top: 50%;
    margin-top: -160px;
    width: 320px;
    height: 320px;
    border-radius: 50%;
    object-fit: cover;
    border: 8px solid rgba(255,255,255,0.35);
    box-shadow: 0 20px 45px rgba(0,0,0,0.35);
    animation: spin 28s linear infinite;
}

@keyframes spin {
    to {
        transform: rotate(360deg);
    }
}

/* ===================== PAGE HEADING ===================== */

.menu-hero {
    text-align: center;
    padding: 48px 8% 25px;
}

.menu-hero h1 {
    font-family: 'Playfair Display', serif;
    font-size: 42px;
    margin-bottom: 12px;
}

.menu-hero h1 span {
    color: #f15a24;
}

.menu-hero p {
    color: #777;
    line-height: 1.7;
    font-size: 16px;
}

/* ===================== SEARCH AND FILTERS ===================== */

.menu-tools {
    padding: 15px 8% 30px;
}

.search-box {
    display: flex;
    max-width: 500px;
    margin: 0 auto 25px;
    background: white;
    padding: 7px;
    border-radius: 40px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.08);
}

.search-box input {
    flex: 1;
    min-width: 0;
    border: none;
    outline: none;
    padding: 13px 18px;
    font-size: 15px;
    background: transparent;
}

.search-box button {
    background: #f15a24;
    color: white;
    border: none;
    padding: 12px 23px;
    border-radius: 30px;
    cursor: pointer;
    font-weight: 600;
}

.filter-container {
    display: flex;
    justify-content: center;
    align-items: stretch;
    flex-wrap: wrap;
    gap: 18px;
    background: transparent;
    padding: 12px 0;
    border-radius: 0;
    box-shadow: none;
}

/* FOOD CATEGORY BUTTONS */

.filter-btn {
    width: 118px;
    min-height: 132px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    gap: 10px;
    background: transparent;
    color: #444;
    border: none;
    padding: 12px 8px;
    border-radius: 0;
    cursor: pointer;
    font-weight: 700;
    transition: 0.25s ease;
}

.filter-btn img {
    width: 76px;
    height: 76px;
    border-radius: 50%;
    object-fit: cover;
    display: block;
    border: 3px solid #ffe2d2;
    background: #fff;
}

.filter-btn span {
    font-size: 13px;
    text-align: center;
    white-space: nowrap;
}

.filter-btn:hover,
.filter-btn.selected {
    background: transparent;
    border-color: transparent;
    color: #f15a24;
    transform: translateY(-3px);
    box-shadow: none;
}

.filter-btn:hover img,
.filter-btn.selected img {
    border-color: #f15a24;
}

/* ===================== MENU CARD GRID ===================== */

.menu-section {
    padding: 20px 8% 55px;
}

.menu-section-title {
    margin: 10px 0 22px;
}

.menu-section-title h2 {
    font-family: 'Playfair Display', serif;
    font-size: 29px;
}

.menu-section-title p {
    color: #777;
    margin-top: 5px;
    font-size: 14px;
}

.menu-container {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 25px;
}

.menu-card {
    background: white;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
    transition: 0.3s;
    display: flex;
    flex-direction: column;
}

.menu-card:hover {
    transform: translateY(-7px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.11);
}

.menu-card img {
    width: 100%;
    height: 205px;
    object-fit: cover;
    display: block;
}

.menu-info {
    padding: 17px;
    display: flex;
    flex-direction: column;
    flex: 1;
}

.menu-info h3 {
    font-size: 19px;
    margin-bottom: 8px;
}

.menu-description {
    color: #777;
    font-size: 14px;
    line-height: 1.6;
    min-height: 45px;
    margin-bottom: 13px;
}

.menu-bottom {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    margin-top: auto;
}

.menu-price {
    color: #f15a24;
    font-size: 19px;
    font-weight: 800;
}

.availability {
    display: inline-block;
    padding: 5px 10px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 700;
}

.available {
    color: #218838;
    background: #e7f6eb;
}

.unavailable {
    color: #c62828;
    background: #fdeaea;
}

.add-btn {
    width: 100%;
    background: #f15a24;
    color: white;
    border: none;
    padding: 11px;
    border-radius: 7px;
    margin-top: 15px;
    cursor: pointer;
    font-weight: 700;
    transition: 0.3s;
}


button.add-btn:hover {
    background-color: #302044 !important;
    color: white !important;
    transform: translateY(-3px);
    box-shadow: 0 5px 12px rgba(48, 32, 68, 0.2);
}

.add-btn:disabled {
    background: #bdbdbd;
    color: white;
    cursor: not-allowed;
}

.no-results {
    display: none;
    text-align: center;
    color: #777;
    padding: 30px;
    grid-column: 1 / -1;
}

/* ===================== FOOTER ===================== */

footer {
    background: #292522;
    color: white;
    text-align: center;
    padding: 22px;
    margin-top: 25px;
}

/* ===================== RESPONSIVE DESIGN ===================== */

@media (max-width: 900px) {

    .hero-wrap {
        padding: 24px 5% 0;
    }

    .hero {
        flex-direction: column;
        text-align: center;
        padding: 40px 22px;
        min-height: auto;
        gap: 30px;
    }

    .hero-content h1 {
        font-size: 40px;
    }

    .hero-stats {
        justify-content: center;
    }

    .hero-visual {
        width: 100%;
        max-width: 440px;
    }

    .hero-card {
        min-height: 300px;
        padding: 30px 24px;
        text-align: left;
    }

    .hero-card-text {
        max-width: 160px;
    }

    .hero-card-text h3 {
        font-size: 26px;
    }

    .plate {
        width: 260px;
        height: 260px;
        right: -60px;
        margin-top: -130px;
    }

    .menu-container {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .filter-container {
        gap: 12px;
        padding: 18px 12px;
    }

    .filter-btn {
        width: 105px;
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

    .hero-content h1 {
        font-size: 34px;
    }

    .hero-content p {
        font-size: 15px;
    }

    .hero-stats {
        justify-content: center;
        gap: 22px;
    }

    .menu-hero h1 {
        font-size: 34px;
    }

    .menu-container {
        grid-template-columns: 1fr;
    }

    .filter-container {
        gap: 10px;
        padding: 15px 8px;
    }

    .filter-btn {
        width: calc(33.333% - 10px);
        min-width: 88px;
        min-height: 118px;
    }

    .filter-btn img {
        width: 66px;
        height: 66px;
    }

    .filter-btn span {
        font-size: 11px;
    }

    .menu-section,
    .menu-tools {
        padding-left: 6%;
        padding-right: 6%;
    }
}

</style>
</head>

<body>

<!-- ===================== CRAVEKART NAVIGATION BAR ===================== -->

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
        <a href="signup.html" class="signup-btn">Sign Up</a>
        <a href="cart.jsp">Cart 🛒</a>
        <a href="${pageContext.request.contextPath}/OrdersServlet">
    Orders 📦
</a>
        <a href="<%= request.getContextPath() %>/ProfileServlet">
    Profile
</a>
        <a href="menu.html" class="active">Menu</a>
    </nav>

</header>


<!-- ===================== HERO SECTION (DARK CARD + ROTATING PLATE) ===================== -->

<section class="hero-wrap">

    <div class="hero">

        <div class="hero-content">

            <span class="hero-badge">
                🚀 Fast delivery in 30 minutes
            </span>

            <h1>
                Delicious food, <span>delivered</span> to your door
            </h1>

            <p>
                Hungry? Order from the best restaurants around you and
                enjoy fresh, hot meals with CraveKart. Great taste is
                just a few taps away.
            </p>

            <div class="hero-stats">

                <div>
                    <h3>500+</h3>
                    <p>Restaurants</p>
                </div>

                <div>
                    <h3>30 min</h3>
                    <p>Avg. delivery</p>
                </div>

                <div>
                    <h3>50K+</h3>
                    <p>Happy customers</p>
                </div>

            </div>

        </div>

        <!-- RIGHT BOX WITH ROTATING PLATE -->

        <div class="hero-visual">

            <div class="hero-card">

                <div class="hero-card-text">

                    <h3>
                        Tasty Food
                        <em>Collection</em>
                    </h3>

                    <hr>

                    <p>Taste that speaks for you.</p>

                </div>

                <img class="plate"
                     src="https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=900&auto=format&fit=crop"
                     alt="Delicious biryani">

            </div>

        </div>

    </div>

</section>


<!-- ===================== MENU PAGE INTRODUCTION ===================== -->

<section class="menu-hero">

    <h1>Explore Our <span>Delicious Menu</span></h1>

    <p>
        Choose your favourite dishes, check their prices and availability,
        and add them to your cart.
    </p>

</section>


<!-- ===================== SEARCH AND CATEGORY FILTERS ===================== -->

<section class="menu-tools">

    <div class="search-box">

        <input type="text" id="menuSearch"
               placeholder="Search menu items..."
               onkeyup="filterMenus()">

        <button type="button" onclick="filterMenus()">Search</button>

    </div>

    <div class="filter-container">

        <!-- CATEGORY IMAGE 02 | South Indian -->

        <button class="filter-btn" onclick="filterByCategory('South Indian', this)">
            <img src="https://images.unsplash.com/photo-1668236543090-82eba5ee5976?w=250&h=250&fit=crop" alt="South Indian food">
            <span>South Indian</span>
        </button>

        <!-- CATEGORY IMAGE 03 | North Indian -->

        <button class="filter-btn" onclick="filterByCategory('North Indian', this)">
            <img src="https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=250&h=250&fit=crop" alt="North Indian food">
            <span>North Indian</span>
        </button>

        <!-- CATEGORY IMAGE 04 | Biryani -->

        <button class="filter-btn" onclick="filterByCategory('Biryani', this)">
            <img src="https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=250&h=250&fit=crop" alt="Biryani">
            <span>Biryani</span>
        </button>

        <!-- CATEGORY IMAGE 05 | Pizza -->

        <button class="filter-btn" onclick="filterByCategory('Pizza', this)">
            <img src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=250&h=250&fit=crop" alt="Pizza">
            <span>Pizza</span>
        </button>

        <!-- CATEGORY IMAGE 06 | Burgers -->

        <button class="filter-btn" onclick="filterByCategory('Burger', this)">
            <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=250&h=250&fit=crop" alt="Burger">
            <span>Burgers</span>
        </button>

        <!-- CATEGORY IMAGE 07 | Chinese -->

        <button class="filter-btn" onclick="filterByCategory('Chinese', this)">
            <img src="https://images.unsplash.com/photo-1585032226651-759b368d7246?w=250&h=250&fit=crop" alt="Chinese food">
            <span>Chinese</span>
        </button>

        <!-- CATEGORY IMAGE 08 | Desserts -->

        <button class="filter-btn" onclick="filterByCategory('Dessert', this)">
            <img src="https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=250&h=250&fit=crop" alt="Desserts">
            <span>Desserts</span>
        </button>

    </div>

</section>


<!--
    CARD DISPLAY GUIDE:
    Every dish is one .menu-card component inside .menu-container.
    data-category is used by the category filter.
    data-name is used by the search function.
    Each card contains: image, name, description, price, availability and Add to Cart.
-->



<!-- ===================== MENU ITEMS ===================== -->

<section class="menu-section">

    <div class="menu-section-title">
        <h2>Our Menu</h2>
        <p>Freshly prepared favorites, all in one place.</p>
    </div>

    <div class="menu-container" id="menuContainer">

        <%
        List<Menu> allMenuByRestaurant =
            (List<Menu>) request.getAttribute("allMenuByrestaurant");

        if (allMenuByRestaurant != null && !allMenuByRestaurant.isEmpty()) {

            for (Menu menu : allMenuByRestaurant) {
        %>

        <div class="menu-card">

            <img src="<%= menu.getImagePath() %>"
                 alt="<%= menu.getItemname() %>">

            <div class="menu-info">

                <h3><%= menu.getItemname() %></h3>

                <p class="menu-description">
                    <%= menu.getDescription() %>
                </p>

                <div class="menu-bottom">

                    <span class="menu-price">
                        ₹<%= menu.getPrice() %>
                    </span>

                    <% if (menu.getIsAvailable()) { %>

                        <span class="availability available">
                            Available
                        </span>

                    <% } else { %>

                        <span class="availability unavailable">
                            Not Available
                        </span>

                    <% } %>

                </div>

             
<form action="CartServlet" method="post">

    <input type="hidden"
           name="menuId"
           value="<%= menu.getMenuid() %>">

    <input type="hidden"
           name="quantity"
           value="1"
           min="1"
           required>

    <input type="hidden"
           name="restaurantid"
           value="<%= menu.getRestaurantid() %>">

    <input type="hidden"
           name="action"
           value="add">

    <button type="submit"
            class="add-btn"
            <%= !menu.getIsAvailable() ? "disabled" : "" %>>
        Add to Cart
    </button>

</form>
               

            </div>

        </div>

        <%
            }

        } else {
        %>

            <p class="no-results" id="noResults">
                No menu items found. Try another search.
            </p>

        <%
        }
        %>

    </div>

</section>



<!-- ===================== FOOTER ===================== -->

<footer>
    © 2026 CraveKart. All Rights Reserved.
</footer>


<script>

/* ===================== MENU SEARCH ===================== */

function filterMenus() {

    const searchText =
        document.getElementById("menuSearch").value.toLowerCase().trim();

    const cards = document.querySelectorAll(".menu-card");

    let visibleCount = 0;

    cards.forEach(card => {

        const cardText = card.innerText.toLowerCase();

        const matchesSearch = cardText.includes(searchText);

        const matchesCategory = activeCategory === "All" ||
            card.dataset.category.toLowerCase() === activeCategory.toLowerCase();

        const shouldShow = matchesSearch && matchesCategory;

        card.style.display = shouldShow ? "flex" : "none";

        if (shouldShow) visibleCount++;

    });

    document.getElementById("noResults").style.display =
        visibleCount === 0 ? "block" : "none";

}


/* ===================== CATEGORY FILTER ===================== */

let activeCategory = "All";

function filterByCategory(category, selectedButton) {

    activeCategory = category;

    document.querySelectorAll(".filter-btn").forEach(button => {
        button.classList.remove("selected");
    });

    selectedButton.classList.add("selected");

    filterMenus();

}


/* ===================== ADD MENU ITEM TO CART ===================== */

/*
   This demo stores menu items in browser localStorage.
   The same cart key is used here as the CraveKart home-page example.
   For a database-backed project, send the selected menu ID to your servlet.
*/

function addToCart(name, price, isAvailable) {

    if (!isAvailable) {

        alert("Sorry, this item is currently unavailable.");

        return;

    }

    let cart = JSON.parse(localStorage.getItem("craveKartCart")) || [];

    cart.push({ name: name, price: price });

    localStorage.setItem("craveKartCart", JSON.stringify(cart));

    alert(name + "added to cart!");

}

</script>

</body>
</html>
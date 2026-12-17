<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.tap.model.Restaurant" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CraveKart - Food Delivery</title>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@700;800&display=swap" rel="stylesheet">

<style>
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


.page {
    display: none !important;
    min-height: 75vh;
}

.page.active {
    display: block !important;
}

#login.active,
#signup.active {
    display: flex !important;
}

/* =====================================
   HERO SECTION
   DARK CARD + ROTATING FOOD PLATE
===================================== */

.hero-wrap {
    padding: 40px 8% 10px;
}

.hero {
    position: relative;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 40px;
    min-height: 520px;
    padding: 60px 56px;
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
    background: radial-gradient(circle at 78% 45%, rgba(241,90,36,0.28), transparent 55%);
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

.search-box {
    display: flex;
    max-width: 520px;
    background: white;
    padding: 8px;
    border-radius: 40px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.35);
}

.search-box input {
    flex: 1;
    min-width: 0;
    border: none;
    outline: none;
    padding: 14px 20px;
    font-size: 15px;
    background: transparent;
    color: #292522;
}

.search-box button {
    background: linear-gradient(135deg, #ff7a3d, #f15a24);
    color: white;
    border: none;
    padding: 14px 30px;
    border-radius: 30px;
    cursor: pointer;
    font-weight: 700;
    font-size: 15px;
    transition: 0.3s;
}

.search-box button:hover {
    transform: scale(1.05);
    box-shadow: 0 6px 18px rgba(241,90,36,0.5);
}

.hero-tags {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 10px;
    margin-top: 22px;
}

.hero-tags small {
    color: #e7d9cf;
    font-weight: 600;
}

.hero-tags span {
    background: rgba(255,255,255,0.18);
    border: 1px solid rgba(255,255,255,0.35);
    color: white;
    padding: 6px 15px;
    border-radius: 20px;
    font-size: 13px;
    font-weight: 600;
}

.hero-stats {
    display: flex;
    gap: 40px;
    margin-top: 34px;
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

/* FOOD CATEGORIES */

.categories {
    padding: 35px 8% 45px;
}

.section-title {
    margin-bottom: 25px;
}

.section-title h2 {
    font-family: 'Playfair Display', serif;
    font-size: 32px;
}

.category-container {
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    gap: 22px;
}

.category-card {
    background: white;
    border-radius: 15px;
    padding: 15px 10px;
    text-align: center;
    cursor: pointer;
    border: 2px solid transparent;
    transition: 0.3s;
}

.category-card:hover,
.category-card.selected {
    border-color: #f15a24;
    transform: translateY(-5px);
    box-shadow: 0 6px 20px rgba(0,0,0,0.07);
}

.category-card img {
    width: 115px;
    height: 100px;
    object-fit: cover;
    border-radius: 50%;
    margin-bottom: 10px;
}

.category-card h3 {
    font-size: 15px;
}

/* RESTAURANTS */

.restaurants {
    padding: 45px 8%;
}

.restaurant-container {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
}

.restaurant-card {
    background: white;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
    transition: 0.3s;
}

.restaurant-card:hover {
    transform: translateY(-7px);
}

.restaurant-card img {
    width: 100%;
    height: 200px;
    object-fit: cover;
}

.restaurant-info {
    padding: 18px;
}

.restaurant-info h3 {
    margin-bottom: 9px;
}

.restaurant-info p {
    color: #777;
    font-size: 14px;
    margin-bottom: 7px;
}

.restaurant-info button,
.primary-btn {
    background: #f15a24;
    color: white;
    border: none;
    padding: 11px 20px;
    border-radius: 7px;
    margin-top: 10px;
    cursor: pointer;
    font-weight: 600;
}

.restaurant-info button:hover,
.primary-btn:hover {
    background: #d94716;
}

.no-results {
    display: none;
    text-align: center;
    color: #777;
    padding: 25px;
}

/* LOGIN AND SIGNUP */

.form-page {
    justify-content: center;
    align-items: center;
    padding: 40px 20px;
}

.form-card {
    background: white;
    width: 100%;
    max-width: 420px;
    padding: 35px;
    border-radius: 15px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.08);
}

.form-card h2 {
    text-align: center;
    margin-bottom: 25px;
    font-family: 'Playfair Display', serif;
}

.form-card input {
    width: 100%;
    padding: 13px;
    border: 1px solid #ddd;
    border-radius: 7px;
    margin-bottom: 15px;
    outline-color: #f15a24;
}

.form-card button {
    width: 100%;
}

.form-card p {
    text-align: center;
    margin-top: 18px;
    font-size: 14px;
}

.form-card a {
    color: #f15a24;
    cursor: pointer;
}

/* CART AND PROFILE */

.content-card {
    background: white;
    max-width: 750px;
    margin: 50px auto;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
}

.cart-item {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    align-items: center;
    border-bottom: 1px solid #eee;
    padding: 15px 0;
}

.remove-btn {
    color: #e53935;
    background: none;
    border: none;
    cursor: pointer;
    font-weight: 600;
}

footer {
    background: #292522;
    color: white;
    text-align: center;
    padding: 22px;
    margin-top: 40px;
}

/* RESPONSIVE DESIGN */

@media(max-width: 900px) {

    .hero-wrap {
        padding: 24px 5% 0;
    }

    .hero {
        flex-direction: column;
        text-align: center;
        padding: 40px 22px;
        min-height: auto;
    }

    .hero-content h1 {
        font-size: 40px;
    }

    .search-box {
        margin: 0 auto;
    }

    .hero-tags,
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

    .restaurant-container {
        grid-template-columns: repeat(2, 1fr);
    }

    .category-container {
        grid-template-columns: repeat(3, 1fr);
    }
}

@media(max-width: 650px) {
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
        gap: 22px;
    }

    .restaurant-container {
        grid-template-columns: 1fr;
    }

    .category-container {
        grid-template-columns: repeat(2, 1fr);
    }

    .section-title h2 {
        font-size: 27px;
    }

    .content-card {
        margin: 25px 15px;
    }
}

/* =====================================
   LOGIN + SIGNUP HERO (DARK CARD + ROTATING PLATE)
===================================== */

#login {
    width: 100%;
    padding: 45px 6%;
}

.signup-overlay {
    position: relative;
    overflow: hidden;
    background: linear-gradient(135deg, #2b1f19 0%, #3a2418 55%, #2a1a12 100%);
    border: 1px solid rgba(255,255,255,0.06);
    border-radius: 32px;
    padding: 55px 56px;
}

.signup-overlay::before {
    content: "";
    position: absolute;
    inset: 0;
    background: radial-gradient(circle at 80% 45%, rgba(241,90,36,0.28), transparent 55%);
    pointer-events: none;
}

.signup-left,
.signup-right {
    position: relative;
    z-index: 2;
}

.signup-right::before {
    content: "";
    position: absolute;
    top: -90px;
    right: -100px;
    width: 260px;
    height: 260px;
    border-radius: 50%;
    background: url('https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=700&auto=format&fit=crop') center / cover no-repeat;
    border: 8px solid rgba(255,255,255,0.3);
    box-shadow: 0 20px 45px rgba(0,0,0,0.4);
    animation: spin 28s linear infinite;
    z-index: 0;
}

.signup-card {
    position: relative;
    z-index: 1;
}

@media (max-width: 850px) {

    #login {
        padding: 20px;
    }

    .signup-overlay {
        padding: 40px 22px;
    }

    .signup-right::before {
        width: 170px;
        height: 170px;
        top: -60px;
        right: -40px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo" onclick="showPage('home')">
        <svg class="logo-icon" viewBox="0 0 64 64" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
            <defs>
                <linearGradient id="logoGrad" x1="0" y1="0" x2="1" y2="1">
                    <stop offset="0%" stop-color="#ffb347"/>
                    <stop offset="100%" stop-color="#f15a24"/>
                </linearGradient>
            </defs>
            <circle cx="32" cy="32" r="30" fill="url(#logoGrad)"/>
            <path d="M20 26h24l-2.5 20a3 3 0 0 1-3 2.6H25.5a3 3 0 0 1-3-2.6L20 26z" fill="white"/>
            <path d="M25 26v-3a7 7 0 0 1 14 0v3" fill="none" stroke="white" stroke-width="3" stroke-linecap="round"/>
            <path d="M32 32c3 3.2 4.2 5 4.2 7.2a4.2 4.2 0 0 1-8.4 0c0-1.2.5-2 1.4-3 .3 1 .9 1.6 1.7 1.8-.4-2 .2-4 1.1-6z" fill="#f15a24"/>
        </svg>
        <span class="logo-text">Crave<span>Kart</span>.</span>
    </div>

   
<nav>
    <a onclick="showPage('home',this)" class="active">Home</a>

    <a href="login.html">Login</a>

    <a href="signup.jsp" class="signup-btn">Sign Up</a>

    <a onclick="showPage('cart',this)">Cart 🛒</a>

    <a href="${pageContext.request.contextPath}/OrdersServlet">Orders 📦</a>

<a href="${pageContext.request.contextPath}/ProfileServlet">
    My Profile 👤
</a>
</nav>
   
</header>

<!-- HOME PAGE -->

<section id="home" class="page active">

    <!-- HERO SECTION -->

    <div class="hero-wrap">

        <div class="hero">

            <div class="hero-content">

                <span class="hero-badge">🚀 Fast delivery in 30 minutes</span>

                <h1>Delicious food, <span>delivered</span> to your door</h1>

                <p>
                    Hungry? Order from the best restaurants around you and
                    enjoy fresh, hot meals with CraveKart. Great taste is
                    just a few taps away.
                </p>

                <div class="search-box">
                    <input type="text" id="searchInput"
                           placeholder="Search restaurants..."
                           onkeyup="searchRestaurants()">
                    <button onclick="searchRestaurants()">Search</button>
                </div>

                <div class="hero-tags">
                    <small>Popular:</small>
                    <span>🍛 Biryani</span>
                    <span>🍕 Pizza</span>
                    <span>🍔 Burger</span>
                    <span>🍜 Chinese</span>
                </div>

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

    </div>

    <!-- FOOD CATEGORIES -->

    <div class="categories">
        <div class="section-title">
            <h2>What's on your mind?</h2>
        </div>

        <div class="category-container">

            <div class="category-card" onclick="filterCategory('Biryani',this)">
                <img src="https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=400&auto=format&fit=crop"
                     alt="Biryani">
                <h3>Biryani</h3>
            </div>

            <div class="category-card" onclick="filterCategory('Pizza',this)">
                <img src="https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400"
                     alt="Pizza">
                <h3>Pizza</h3>
            </div>

            <div class="category-card" onclick="filterCategory('Burger',this)">
                <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400" alt="Burger">
                <h3>Burger</h3>
            </div>

            <div class="category-card" onclick="filterCategory('Chinese',this)">
                <img src="https://images.unsplash.com/photo-1585032226651-759b368d7246?w=400" alt="Chinese">
                <h3>Chinese</h3>
            </div>

            <div class="category-card" onclick="filterCategory('Desserts',this)">
                <img src="https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=400" alt="Desserts">
                <h3>Desserts</h3>
            </div>

        </div>
    </div>

    <!-- RESTAURANTS -->

    <div class="restaurants">
        <div class="section-title">
            <h2>Popular Restaurants</h2>
            <p>Explore the best food around you</p>
        </div>

        <div class="restaurant-container">

        <%
            List<Restaurant> allRestaurant =
                (List<Restaurant>) request.getAttribute("allRestaurant");

            if (allRestaurant != null && !allRestaurant.isEmpty()) {

                for (Restaurant restaurant : allRestaurant) {
        %>

<a href="menu?restaurantid=<%= restaurant.getRestaurantid()%>">

    <div class="restaurant-card"
         data-category="<%= restaurant.getCuisineType() %>">

        <img src="<%= request.getContextPath() + "/" + restaurant.getImagePath() %>"
             alt="<%= restaurant.getName() %>">

        <div class="restaurant-info">

            <h3><%= restaurant.getName() %></h3>

            <p>
                ⭐ <%= restaurant.getRating() %> |
                <%= restaurant.getDeliveryTime() %> mins
            </p>

            <p><%= restaurant.getCuisineType() %></p>

            <p><%= restaurant.getAddress() %></p>

            

        </div>
    </div>

</a>

        <%
                }
            } else {
        %>

            <p>No restaurants available.</p>

        <%
            }
        %>

        </div>

        <p class="no-results" id="noResults">
            No restaurants found. Try another search.
        </p>
    </div>

</section>



<!-- LOGIN PAGE -->

<section id="login" class="page">

    <div class="signup-overlay">

        <!-- LEFT SIDE CONTENT -->

        <div class="signup-left">

            <span class="signup-badge">
                🍽️ Welcome Back to CraveKart
            </span>

            <h1>
                Your Favourite Food,
                <span>Just One Click Away!</span>
            </h1>

            <p>
                Login to your CraveKart account and continue
                exploring delicious meals from your favourite
                restaurants. Order your favourite food and enjoy
                a wonderful dining experience at home.
            </p>

            <div class="signup-features">

                <div>🍕 Explore Your Favourite Restaurants</div>

                <div>🚀 Order Food Quickly and Easily</div>

                <div>❤️ Enjoy Delicious Meals Anytime</div>

            </div>

        </div>


        <!-- RIGHT SIDE LOGIN FORM -->

        <div class="signup-right">

            <div class="signup-card">

                <h2>Welcome Back!</h2>

                <p class="signup-subtitle">
                    Login to continue your food journey!
                </p>

                <form action="login" method="post">

                    <div class="signup-group">

                        <label for="loginEmail">Email</label>

                        <input
                            type="email"
                            id="loginEmail"
                            name="username"
                            placeholder="example@gmail.com"
                            required>

                    </div>


                    <div class="signup-group">

                        <label for="loginPassword">Password</label>

                        <input
                            type="password"
                            id="loginPassword"
                            name="password"
                            placeholder="Enter your password"
                            required>

                    </div>


                    <button type="submit" class="signup-submit">
                        Login to Account
                    </button>

                </form>

                <p class="signup-login">
                    Don't have an account?

                    <a onclick="showPage('signup')">
                        Create Account
                    </a>

                </p>

            </div>

        </div>

    </div>

</section>





<!-- SIGN UP PAGE -->

<section id="signup" class="page">

    <div class="signup-overlay">

        <!-- LEFT SIDE CONTENT -->

        <div class="signup-left">

            <span class="signup-badge">
                🍽️ Welcome to CraveKart
            </span>

            <h1>
                Delicious Food,
                <span>Happy Moments!</span>
            </h1>

            <p>
                Join CraveKart and explore delicious meals from
                your favourite restaurants. Order your favourite
                food and enjoy every bite!
            </p>

            <div class="signup-features">

                <div>🍕 Discover Amazing Restaurants</div>

                <div>🚀 Fast and Easy Food Ordering</div>

                <div>❤️ Fresh Food Delivered to Your Door</div>

            </div>

        </div>


        <!-- RIGHT SIDE SIGNUP FORM -->

        <div class="signup-right">

            <div class="signup-card">

                <h2>Create Account</h2>

                <p class="signup-subtitle">
                    Sign up to get started with CraveKart
                </p>

                
<form action="${pageContext.request.contextPath}/SingupServlet"
      method="post"
      id="signupForm">
                

                    <div class="signup-group">

                        <label for="signupName">User Name</label>

                        <input
                            type="text"
                            id="signupName"
                            name="username"
                            placeholder="Enter your  name"
                            required>

                    </div>


                    <div class="signup-group">

                        <label for="signupEmail">Email</label>

                        <input
                            type="email"
                            id="signupEmail"
                            name="email"
                            placeholder="example@gmail.com"
                            required>

                    </div>


                    <div class="signup-group">

                        <label for="signupPassword">Password</label>

                        <input
                            type="password"
                            id="signupPassword"
                            name="password"
                            placeholder="Enter your password"
                            minlength="8"
                            required>

                    </div>


                    <div class="signup-group">

                        <label for="signupAddress">Address</label>

                        <textarea
                            id="signupAddress"
                            name="address"
                            placeholder="Enter your address"
                            required></textarea>

                    </div>


                    <div class="signup-group">

                        <label for="signupRole">Role</label>

                        <select id="signupRole" name="role" required>

                            <option value="" disabled selected>
                                Select your role
                            </option>

                            <option value="user">User</option>

                            <option value="customer">Customer</option>

                        </select>

                    </div>


                    <button type="submit" class="signup-submit">
                        Create Account
                    </button>

                </form>

                <p class="signup-login">
                    Already have an account?
                    <a onclick="showPage('login')">Login</a>
                </p>

            </div>

        </div>

    </div>

</section>


<!-- CART PAGE -->

<section id="cart" class="page">
    <div class="content-card">
        <h2>🛒 Your Cart</h2>
        <div id="cartItems"></div>
        <h3 id="cartTotal" style="margin-top:20px;">Total: ₹0</h3>
    </div>
</section>

<!-- PROFILE PAGE -->

<section id="profile" class="page">
    <div class="content-card">
        <h2>👤 My Profile</h2>
        <div id="profileDetails" style="margin-top:20px;"></div>
        <button class="primary-btn" onclick="logoutUser()">Logout</button>
    </div>
</section>

<footer>
    © 2026 CraveKart. All Rights Reserved.
</footer>

<script>
let users = JSON.parse(localStorage.getItem("craveKartUsers")) || [];
let currentUser = JSON.parse(localStorage.getItem("craveKartCurrentUser")) || null;
let cart = JSON.parse(localStorage.getItem("craveKartCart")) || [];

function showPage(pageId, clickedLink) {
    document.querySelectorAll(".page").forEach(page => {
        page.classList.remove("active");
    });

    document.getElementById(pageId).classList.add("active");

    document.querySelectorAll("nav a").forEach(link => {
        link.classList.remove("active");
    });

    if (clickedLink) {
        clickedLink.classList.add("active");
    } else {
        document.querySelectorAll("nav a").forEach(link => {
            if (link.getAttribute("onclick")?.includes("'" + pageId + "'")) {
                link.classList.add("active");
            }
        });
    }

    if (pageId === "cart") displayCart();
    if (pageId === "profile") displayProfile();

    window.scrollTo(0, 0);
}

function signupUser(event) {
    event.preventDefault();

    let name = document.getElementById("signupName").value;
    let email = document.getElementById("signupEmail").value;
    let password = document.getElementById("signupPassword").value;

    if (users.some(user => user.email === email)) {
        alert("This email is already registered. Please login.");
        return;
    }

    let user = {name, email, password};

    users.push(user);
    currentUser = user;

    localStorage.setItem("craveKartUsers", JSON.stringify(users));
    localStorage.setItem("craveKartCurrentUser", JSON.stringify(currentUser));

    alert("Account created successfully!");
    document.querySelector("#signup form").reset();
    showPage("profile");
}




function loginUser(event) {

    event.preventDefault();

    let username = document.getElementById("loginUsername").value;

    let password = document.getElementById("loginPassword").value;

    let user = users.find(user =>
        user.name === username && user.password === password
    );

    if (user) {

        currentUser = user;

        localStorage.setItem(
            "craveKartCurrentUser",
            JSON.stringify(currentUser)
        );

        alert("Login successful!");

        document.querySelector("#login form").reset();

        showPage("profile");

    } else {

        alert("Invalid username or password!");

    }

}

function logoutUser() {
    currentUser = null;
    localStorage.removeItem("craveKartCurrentUser");
    alert("Logged out successfully!");
    showPage("home");
}

function addToCart(name, price) {
    cart.push({name, price});
    localStorage.setItem("craveKartCart", JSON.stringify(cart));
    alert(name + " added to cart!");
}

function displayCart() {
    let container = document.getElementById("cartItems");
    let total = 0;

    if (cart.length === 0) {
        container.innerHTML = "<p style='margin-top:20px;color:#777;'>Your cart is empty.</p>";
    } else {
        container.innerHTML = cart.map((item, index) => {
            total += item.price;

            return `
                <div class="cart-item">
                    <div>
                        <strong>${item.name}</strong>
                        <p>₹${item.price}</p>
                    </div>
                    <button class="remove-btn" onclick="removeItem(${index})">Remove</button>
                </div>
            `;
        }).join("");
    }

    document.getElementById("cartTotal").innerText = "Total: ₹" + total;
}

function removeItem(index) {
    cart.splice(index, 1);
    localStorage.setItem("craveKartCart", JSON.stringify(cart));
    displayCart();
}

function displayProfile() {
    let container = document.getElementById("profileDetails");

    if (currentUser) {
        container.innerHTML = `
            <p><strong>Name:</strong> ${currentUser.name}</p>
            <p style="margin-top:10px;"><strong>Email:</strong> ${currentUser.email}</p>
        `;
    } else {
        container.innerHTML = `
            <p>You are not logged in.</p>
            <button class="primary-btn" onclick="showPage('login')">Login</button>
        `;
    }
}

function searchRestaurants() {
    document.querySelectorAll(".category-card").forEach(card => {
        card.classList.remove("selected");
    });

    let search = document.getElementById("searchInput").value.toLowerCase();
    let visibleCount = 0;

    document.querySelectorAll(".restaurant-card").forEach(card => {
        let text = card.innerText.toLowerCase();
        let matches = text.includes(search);

        card.style.display = matches ? "block" : "none";
        if (matches) visibleCount++;
    });

    document.getElementById("noResults").style.display =
        visibleCount === 0 ? "block" : "none";
}

function filterCategory(category, selectedCard) {
    document.getElementById("searchInput").value = "";

    document.querySelectorAll(".category-card").forEach(card => {
        card.classList.remove("selected");
    });

    selectedCard.classList.add("selected");

    let visibleCount = 0;

    document.querySelectorAll(".restaurant-card").forEach(card => {
        let categories = card.dataset.category.toLowerCase();
        let matches = categories.includes(category.toLowerCase());

        card.style.display = matches ? "block" : "none";
        if (matches) visibleCount++;
    });

    document.getElementById("noResults").style.display =
        visibleCount === 0 ? "block" : "none";

    document.querySelector(".restaurants").scrollIntoView({
        behavior: "smooth"
    });
}
</script>

</body>
</html>
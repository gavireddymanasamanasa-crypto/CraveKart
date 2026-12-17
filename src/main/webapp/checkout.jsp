<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Cart, com.tap.model.CartItem" %>

<%
    Cart cart = (Cart) session.getAttribute("cart");

    double subtotal = 0.0;
    int totalQuantity = 0;

    if (cart != null && cart.getItems() != null) {
        for (CartItem item : cart.getItems().values()) {
            subtotal += item.getPrice() * item.getQuantity();
            totalQuantity += item.getQuantity();
        }
    }

    double deliveryFee = 40.0;
    double cgst = subtotal * 0.025;
    double sgst = subtotal * 0.025;
    double discount = 0.0;
    double grandTotal = subtotal + deliveryFee + cgst + sgst - discount;
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CraveKart - Checkout</title>

    <!-- External CSS -->
    <link rel="stylesheet" href="checkout.css">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">
</head>

<body>

    <!-- HEADER -->
    <header class="checkout-header">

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
   <a href="${pageContext.request.contextPath}/callRestaurantServlet">Home</a>
     <a href="${pageContext.request.contextPath}/menu.jsp">Menu</a>

    <a href="${pageContext.request.contextPath}/CartServlet">
        Cart 🛒
    </a>
    <a href="${pageContext.request.contextPath}/OrdersServlet">
    Orders 📦
</a>
</nav>

    </header>


    <!-- PAGE TITLE -->
    <section class="checkout-hero">

        <h1>Complete Your Order</h1>

        <p>Just a few details before your delicious food arrives.</p>

    </section>


    <!-- MAIN CHECKOUT CONTAINER -->
    <main class="checkout-container">


        <!-- LEFT SECTION -->
        <section class="checkout-left">

            <form action="CheckoutServlet" method="post">


                <!-- DELIVERY DETAILS -->
                <div class="checkout-card">

                    <h2>Delivery Details</h2>

                    <p class="section-description">
                        Enter your delivery information.
                    </p>


                    <div class="form-group">

                        <label for="fullName">Full Name</label>

                        <input type="text"
                               id="fullName"
                               name="fullName"
                               placeholder="Enter your full name"
                               required>

                    </div>


                    <div class="form-row">

                        <div class="form-group">

                            <label for="mobile">Mobile Number</label>

                            <input type="tel"
                                   id="mobile"
                                   name="mobile"
                                   placeholder="Enter mobile number"
                                   pattern="[0-9]{10}"
                                   maxlength="10"
                                   required>

                        </div>


                        <div class="form-group">

                            <label for="email">Email Address</label>

                            <input type="email"
                                   id="email"
                                   name="email"
                                   placeholder="Enter email address"
                                   required>

                        </div>

                    </div>


                    <div class="form-group">

                        <label for="address">House / Building / Street</label>

                        <textarea id="address"
                                  name="address"
                                  placeholder="Enter your complete address"
                                  rows="3"
                                  required></textarea>

                    </div>


                    <div class="form-group">

                        <label for="area">Area / Locality</label>

                        <input type="text"
                               id="area"
                               name="area"
                               placeholder="Enter your area"
                               required>

                    </div>


                    <div class="form-group">

                        <label for="landmark">Nearest Landmark</label>

                        <input type="text"
                               id="landmark"
                               name="landmark"
                               placeholder="E.g. Near bus stop, temple, etc.">

                    </div>


                    <div class="form-row">

                        <div class="form-group">

                            <label for="city">City</label>

                            <input type="text"
                                   id="city"
                                   name="city"
                                   placeholder="Enter city"
                                   required>

                        </div>


                        <div class="form-group">

                            <label for="state">State</label>

                            <input type="text"
                                   id="state"
                                   name="state"
                                   placeholder="Enter state"
                                   required>

                        </div>

                    </div>


                    <div class="form-group">

                        <label for="pincode">PIN Code</label>

                        <input type="text"
                               id="pincode"
                               name="pincode"
                               placeholder="Enter 6-digit PIN code"
                               pattern="[0-9]{6}"
                               maxlength="6"
                               required>

                    </div>

                </div>



                <!-- PAYMENT DETAILS -->
                <div class="checkout-card payment-card">

                    <h2>Payment Method</h2>

                    <p class="section-description">
                        Choose how you would like to pay.
                    </p>


                    <div class="payment-option">

                        <label>

                            <input type="radio"
                                   name="paymentMethod"
                                   value="COD"
                                   required>

                            <span class="payment-icon"></span>

                            <span>
                                <strong>Cash on Delivery</strong>
                                <small>Pay when your order arrives</small>
                            </span>

                        </label>

                    </div>


                    <div class="payment-option">

                        <label>

                            <input type="radio"
                                   name="paymentMethod"
                                   value="GOOGLE_PAY">

                            <span class="payment-icon"></span>

                            <span>
                                <strong>Google Pay</strong>
                                <small>Pay using Google Pay</small>
                            </span>

                        </label>

                    </div>


                    <div class="payment-option">

                        <label>

                            <input type="radio"
                                   name="paymentMethod"
                                   value="PHONEPE">

                            <span class="payment-icon"></span>

                            <span>
                                <strong>PhonePe</strong>
                                <small>Pay using PhonePe</small>
                            </span>

                        </label>

                    </div>


                    <div class="payment-option">

                        <label>

                            <input type="radio"
                                   name="paymentMethod"
                                   value="UPI">

                            <span class="payment-icon"></span>

                            <span>
                                <strong>Other UPI</strong>
                                <small>Pay using your UPI application</small>
                            </span>

                        </label>

                    </div>


                    <div class="payment-option">

                        <label>

                            <input type="radio"
                                   name="paymentMethod"
                                   value="CARD">

                            <span class="payment-icon"></span>

                            <span>
                                <strong>Credit / Debit Card</strong>
                                <small>Continue to secure card payment</small>
                            </span>

                        </label>

                    </div>

                </div>



                <!-- PAYMENT ERROR MESSAGE -->
                <% if (request.getParameter("error") != null) { %>
                    <p style="color:#c0392b;font-weight:600;margin-bottom:15px;">
                        Could not complete the payment. Please try again or choose Cash on Delivery.
                    </p>
                <% } %>


                <!-- PROCEED TO PAYMENT BUTTON -->
                <button type="submit" class="place-order-btn">
                    Proceed to Payment
                </button>


            </form>

        </section>



        <!-- RIGHT SECTION: ORDER SUMMARY -->
        <aside class="checkout-right">

            <div class="checkout-card order-summary">

                <h2>Order Summary</h2>


                <div class="summary-item">

                    <span>Total Items</span>

                    <span><%= totalQuantity %></span>

                </div>


                <div class="summary-item">

                    <span>Item Total</span>

                    <span>₹<%= String.format("%.2f", subtotal) %></span>

                </div>


                <div class="summary-item">

                    <span>CGST (2.5%)</span>

                    <span>₹<%= String.format("%.2f", cgst) %></span>

                </div>


                <div class="summary-item">

                    <span>SGST (2.5%)</span>

                    <span>₹<%= String.format("%.2f", sgst) %></span>

                </div>


                <div class="summary-item">

                    <span>Delivery Fee</span>

                    <span>₹<%= String.format("%.2f", deliveryFee) %></span>

                </div>


                <div class="summary-item discount-row">

                    <span>Discount</span>

                    <span>- ₹<%= String.format("%.2f", discount) %></span>

                </div>


                <hr>


                <!-- GRAND TOTAL -->
                <div class="summary-total">

                    <strong>Grand Total</strong>

                    <strong>₹<%= String.format("%.2f", grandTotal) %></strong>

                </div>
                <!-- EDIT CART -->
                  <a href="cart.jsp" class="edit-cart-btn">
                      ← Edit Cart
                   </a>

                <!-- BACK TO CART -->
                <a href="cart.jsp" class="back-to-cart">
                    ← Back to Cart
                </a>

            </div>

        </aside>


    </main>



    <!-- FOOTER -->
    <footer class="checkout-footer">

        <p>© 2026 CraveKart. Made with ❤️ for food lovers.</p>

    </footer>


</body>
</html>
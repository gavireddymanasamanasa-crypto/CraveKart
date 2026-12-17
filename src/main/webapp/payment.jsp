
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User" %>

<%!
    private String js(String value) {
        if (value == null) return "";
        return value.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\r", "\\r")
                    .replace("\n", "\\n")
                    .replace("<", "\\u003C");
    }
%>

<%
    User user = (User) session.getAttribute("user");

    String rzpOrderId = (String) session.getAttribute("rzpOrderId");
    String keyId = (String) session.getAttribute("rzpKeyId");
    String payMethod = (String) session.getAttribute("payMethod");

    Object amountObject = session.getAttribute("rzpAmount");

    if (user == null || rzpOrderId == null || keyId == null
            || payMethod == null || !(amountObject instanceof Number)) {
        response.sendRedirect("checkout.jsp");
        return;
    }

    long amount = ((Number) amountObject).longValue();

    if (amount <= 0) {
        response.sendRedirect("checkout.jsp?error=payment");
        return;
    }

    double amountInRupees = amount / 100.0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CraveKart - Secure Payment</title>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap"
          rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'DM Sans', sans-serif;
            background: #fffaf5;
            color: #302b2b;
            min-height: 100vh;
        }

        .header {
            background: white;
            padding: 18px 8%;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
        }

        .logo {
            text-decoration: none;
            font-family: 'Playfair Display', serif;
            font-size: 27px;
            font-weight: 700;
            color: #f15a24;
        }

        .logo span {
            color: #302b2b;
        }

        .container {
            max-width: 520px;
            margin: 65px auto;
            padding: 0 18px;
        }

        .payment-card {
            background: white;
            padding: 38px 30px;
            border-radius: 18px;
            box-shadow: 0 10px 35px rgba(0,0,0,0.07);
            text-align: center;
        }

        .payment-icon {
            width: 75px;
            height: 75px;
            background: #fff0e8;
            color: #f15a24;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 32px;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 29px;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #777;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 28px;
        }

        .amount-box {
            background: #fff7f1;
            border: 1px solid #ffe2d1;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 24px;
        }

        .amount-label {
            color: #777;
            font-size: 13px;
            margin-bottom: 7px;
        }

        .amount {
            color: #f15a24;
            font-size: 32px;
            font-weight: 700;
        }

        .method {
            color: #555;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .pay-btn {
            width: 100%;
            border: none;
            border-radius: 9px;
            padding: 15px;
            background: linear-gradient(135deg, #ffb347, #f15a24);
            color: white;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.2s;
        }

        .pay-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 7px 18px rgba(241,90,36,0.25);
        }

        .pay-btn:disabled {
            opacity: 0.65;
            cursor: not-allowed;
            transform: none;
        }

        .cancel-link {
            display: inline-block;
            margin-top: 22px;
            color: #777;
            text-decoration: none;
            font-size: 14px;
        }

        .cancel-link:hover {
            color: #f15a24;
        }

        .secure-text {
            margin-top: 25px;
            color: #888;
            font-size: 12px;
        }

        .status {
            display: none;
            margin-top: 18px;
            padding: 12px;
            border-radius: 8px;
            font-size: 14px;
            line-height: 1.5;
        }

        .status.error {
            display: block;
            background: #fff0f0;
            color: #c0392b;
        }

        /* Payment processing overlay */
        .overlay {
            display: none;
            position: fixed;
            inset: 0;
            z-index: 9999;
            background: rgba(255,250,245,0.97);
            align-items: center;
            justify-content: center;
            flex-direction: column;
            text-align: center;
            padding: 20px;
        }

        .coin {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            background: linear-gradient(135deg, #ffcf70, #f15a24);
            border: 6px solid #ffd88e;
            color: white;
            font-size: 35px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 8px 25px rgba(241,90,36,0.25);
            animation: rotateCoin 1.2s linear infinite;
        }

        @keyframes rotateCoin {
            from {
                transform: rotateY(0deg);
            }
            to {
                transform: rotateY(360deg);
            }
        }

        .overlay h2 {
            font-family: 'Playfair Display', serif;
            margin-top: 25px;
            font-size: 25px;
        }

        .overlay p {
            color: #777;
            margin-top: 10px;
            font-size: 14px;
        }

        .loader {
            width: 32px;
            height: 32px;
            border: 4px solid #ffe0d0;
            border-top-color: #f15a24;
            border-radius: 50%;
            margin-top: 22px;
            animation: spin 0.8s linear infinite;
        }

        @keyframes spin {
            to {
                transform: rotate(360deg);
            }
        }

        @media(max-width: 480px) {
            .payment-card {
                padding: 30px 20px;
            }

            h1 {
                font-size: 25px;
            }
        }
    </style>
</head>

<body>

    <header class="header">
        <a href="callRestaurantServlet" class="logo">
            Crave<span>Kart.</span>
        </a>
    </header>

    <main class="container">

        <section class="payment-card">

            <div class="payment-icon">₹</div>

            <h1>Secure Payment</h1>

            <p class="subtitle">
                Complete your payment securely through Razorpay.
            </p>

            <div class="amount-box">
                <p class="amount-label">Total Amount to Pay</p>
                <div class="amount">
                    ₹<%= String.format("%.2f", amountInRupees) %>
                </div>
            </div>

            <p class="method">
                Selected method:
                <strong>
                    <%= "GOOGLE_PAY".equals(payMethod) ? "Google Pay (UPI)"
                        : "PHONEPE".equals(payMethod) ? "PhonePe (UPI)"
                        : "UPI".equals(payMethod) ? "Other UPI"
                        : "CARD".equals(payMethod) ? "Credit / Debit Card"
                        : "Online Payment" %>
                </strong>
            </p>

            <button type="button" id="payBtn" class="pay-btn">
                Pay Now
            </button>

            <div id="status" class="status"></div>

            <a href="checkout.jsp" class="cancel-link">
                ← Back to Checkout
            </a>

            <p class="secure-text">
                🔒 Secure payment powered by Razorpay
            </p>

        </section>

    </main>

    <!-- Rotating coin processing overlay -->
    <div class="overlay" id="overlay">

        <div class="coin">₹</div>

        <h2>Verifying Your Payment</h2>

        <p>
            Please wait. Do not close or refresh this page.
        </p>

        <div class="loader"></div>

    </div>

    <!-- Hidden form to send Razorpay response to Java Servlet -->
    <form id="verifyForm"
          action="<%= request.getContextPath() %>/VerifyPaymentServlet"
          method="post"
          style="display:none;">

        <input type="hidden"
               name="razorpay_payment_id"
               id="razorpay_payment_id">

        <input type="hidden"
               name="razorpay_order_id"
               id="razorpay_order_id">

        <input type="hidden"
               name="razorpay_signature"
               id="razorpay_signature">

    </form>

    <!-- Razorpay Checkout -->
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

    <script>
        const payMethod = "<%= js(payMethod) %>";

        const payButton = document.getElementById("payBtn");
        const statusBox = document.getElementById("status");

        let paymentOpened = false;

        function showError(message) {
            statusBox.textContent = message;
            statusBox.className = "status error";
            payButton.disabled = false;
            payButton.textContent = "Try Again";
            paymentOpened = false;
        }

        function openPayment() {

            if (paymentOpened) {
                return;
            }

            if (typeof Razorpay === "undefined") {
                showError("Razorpay could not load. Please check your internet connection.");
                return;
            }

            paymentOpened = true;
            payButton.disabled = true;
            payButton.textContent = "Opening Secure Payment...";
            statusBox.style.display = "none";

            const options = {

                key: "<%= js(keyId) %>",

                amount: <%= amount %>,

                currency: "INR",

                name: "CraveKart",

                description: "Food Order Payment",

                order_id: "<%= js(rzpOrderId) %>",

                prefill: {
                    name: "<%= js(user.getName()) %>",
                    email: "<%= js(user.getEmail()) %>"
                },

                method: {
                    upi: payMethod !== "CARD",
                    card: payMethod === "CARD",
                    netbanking: false,
                    wallet: false,
                    emi: false,
                    paylater: false
                },

                theme: {
                    color: "#f15a24"
                },

                handler: function(response) {

                    document.getElementById("overlay").style.display = "flex";

                    document.getElementById("razorpay_payment_id").value =
                        response.razorpay_payment_id;

                    document.getElementById("razorpay_order_id").value =
                        response.razorpay_order_id;

                    document.getElementById("razorpay_signature").value =
                        response.razorpay_signature;

                    document.getElementById("verifyForm").submit();
                },

                modal: {
                    ondismiss: function() {
                        showError("Payment was cancelled. You can try again.");
                    }
                }
            };

            const razorpay = new Razorpay(options);

            razorpay.on("payment.failed", function(response) {

                const message =
                    response.error &&
                    response.error.description
                    ? response.error.description
                    : "Payment failed. Please try again.";

                showError(message);
            });

            razorpay.open();
        }

        payButton.addEventListener("click", openPayment);
    </script>

</body>
</html>

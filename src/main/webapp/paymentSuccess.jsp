<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    response.setHeader("Cache-Control", "no-store");

    Integer orderId = (Integer) session.getAttribute("orderId");

    if (orderId == null) {
        response.sendRedirect("OrdersServlet");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CraveKart - Payment Successful</title>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">

    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'DM Sans', sans-serif; background: #fffaf5; color: #30251f;
            min-height: 100vh; display: flex; align-items: center; justify-content: center;
            padding: 20px; text-align: center;
        }
        .box {
            background: white; max-width: 420px; width: 100%;
            padding: 45px 30px; border-radius: 22px;
            box-shadow: 0 15px 40px #4b2c1b20;
        }
        .tick { width: 110px; height: 110px; }
        .tick circle {
            fill: none; stroke: #28a745; stroke-width: 5;
            stroke-dasharray: 300; stroke-dashoffset: 300;
            animation: draw 0.7s ease forwards;
        }
        .tick path {
            fill: none; stroke: #28a745; stroke-width: 6;
            stroke-linecap: round; stroke-linejoin: round;
            stroke-dasharray: 60; stroke-dashoffset: 60;
            animation: draw 0.5s ease 0.6s forwards;
        }
        @keyframes draw { to { stroke-dashoffset: 0; } }

        h1 {
            font-family: 'Playfair Display', serif; font-size: 28px;
            margin-top: 22px; color: #218838;
        }
        p { color: #887a70; font-size: 14px; margin-top: 10px; line-height: 1.6; }
        a { color: #f15a24; font-weight: 700; text-decoration: none; }
    </style>
</head>
<body>

<div class="box">

    <svg class="tick" viewBox="0 0 100 100" aria-hidden="true">
        <circle cx="50" cy="50" r="46"/>
        <path d="M28 52 L44 68 L73 36"/>
    </svg>

    <h1>Payment Successful!</h1>
    <p>Your payment for order #<%= orderId %> was received.</p>
    <p>Taking you to your order confirmation...</p>
    <p><a href="OrderConfirmationServlet">Continue now</a></p>

</div>

<script>
    setTimeout(function () {
        window.location.href = "OrderConfirmationServlet";
    }, 3000);
</script>

</body>
</html>
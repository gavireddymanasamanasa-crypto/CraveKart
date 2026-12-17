
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CraveKart - Login</title>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'DM Sans', sans-serif;
    background: #fffaf5;
    color: #30251f;
    min-height: 100vh;
}

header {
    height: 75px;
    background: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 7%;
    box-shadow: 0 2px 12px #0000000c;
}

.logo {
    color: #f15a24;
    font-family: 'Playfair Display', serif;
    font-size: 29px;
    font-weight: bold;
}

nav a {
    text-decoration: none;
    color: #44372f;
    margin-left: 22px;
    font-weight: 600;
}

nav a:hover {
    color: #f15a24;
}

.hero {
    max-width: 1150px;
    min-height: 570px;
    margin: 45px auto;
    border-radius: 28px;
    overflow: hidden;
    display: grid;
    grid-template-columns: 1fr 1fr;
    background: linear-gradient(135deg,#2b1f19,#3a2418 55%,#2a1a12);
    box-shadow: 0 15px 40px #4b2c1b20;
}

.left {
    color: white;
    padding: 65px 50px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.left h1 {
    font-family: 'Playfair Display', serif;
    font-size: 42px;
    margin-bottom: 20px;
}

.left p {
    color: #f5d9c8;
    line-height: 1.8;
}

.features {
    margin-top: 30px;
    line-height: 2.8;
    color: #ffe5d5;
}

.right {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 35px;
}

.login-card {
    width: 100%;
    max-width: 420px;
    background: white;
    padding: 35px;
    border-radius: 22px;
}

.login-card h2 {
    font-family: 'Playfair Display', serif;
    font-size: 29px;
    text-align: center;
    margin-bottom: 8px;
}

.subtitle {
    color: #887a70;
    text-align: center;
    font-size: 14px;
    margin-bottom: 25px;
}

.tabs {
    display: flex;
    background: #fff2e9;
    padding: 5px;
    border-radius: 10px;
    margin-bottom: 25px;
}

.tabs button {
    width: 50%;
    border: none;
    padding: 12px 5px;
    cursor: pointer;
    border-radius: 8px;
    background: transparent;
    color: #765b4d;
    font-weight: 700;
}

.tabs button.active {
    background: #f15a24;
    color: white;
}

.panel {
    display: none;
}

.panel.active {
    display: block;
}

label {
    display: block;
    font-size: 14px;
    font-weight: 600;
    margin: 15px 0 7px;
}

input {
    width: 100%;
    padding: 13px;
    border: 1px solid #e7dcd4;
    border-radius: 9px;
    outline: none;
    font-family: inherit;
}

input:focus {
    border-color: #f15a24;
}

.login-btn {
    width: 100%;
    padding: 14px;
    margin-top: 22px;
    border: none;
    border-radius: 9px;
    background: #f15a24;
    color: white;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
}

.login-btn:hover {
    background: #d94b1b;
}

.message {
    margin-top: 15px;
    text-align: center;
    font-size: 13px;
    color: #c0392b;
    min-height: 18px;
}

#otpSection {
    display: none;
}

.signup {
    text-align: center;
    margin-top: 22px;
    font-size: 14px;
    color: #77675d;
}

.signup a {
    color: #f15a24;
    font-weight: 700;
    text-decoration: none;
}

footer {
    text-align: center;
    padding: 20px;
    color: #8a7c72;
}

@media(max-width: 800px) {
    .hero {
        grid-template-columns: 1fr;
        margin: 20px;
    }

    .left {
        padding: 40px 30px;
    }

    .left h1 {
        font-size: 32px;
    }

    .right {
        padding: 20px;
    }

    nav a {
        margin-left: 7px;
        font-size: 12px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">CraveKart</div>

    <nav>
        <a href="${pageContext.request.contextPath}/home">Home</a>
        <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
<a href="${pageContext.request.contextPath}/signup.jsp">
    Signup
</a>
        <a href="${pageContext.request.contextPath}/cart.jsp">Cart 🛒</a>
        <a href="${pageContext.request.contextPath}/profile.jsp">Profile 👤</a>
    </nav>
</header>

<div class="hero">

    <section class="left">
        <h1>Welcome Back to CraveKart!</h1>

        <p>
            Your favourite food, just one click away!
            Sign in to explore delicious meals and enjoy
            convenient food delivery.
        </p>

        <div class="features">
            <p>🍕 Delicious food from your favourite restaurants</p>
            <p>🚚 Fast and convenient delivery</p>
            <p>❤️ Your favourite meals in one place</p>
        </div>
    </section>

    <section class="right">
        <div class="login-card">

            <h2>Welcome Back!</h2>
            <p class="subtitle">Login to your CraveKart account</p>

            <div class="tabs">
                <button type="button" id="emailTab"
                    class="active" onclick="showTab('email')">
                    Email Login
                </button>

                <button type="button" id="phoneTab"
                    onclick="showTab('phone')">
                    Mobile OTP
                </button>
            </div>

            <!-- EMAIL LOGIN -->
            <div id="emailPanel" class="panel active">

                <form action="${pageContext.request.contextPath}/login"
                      method="post">

                    <label>Email Address</label>
                    <input type="email" name="username"
                           placeholder="Enter your email" required>

                    <label>Password</label>
                    <input type="password" name="password"
                           placeholder="Enter your password" required>

                    <button type="submit" class="login-btn">
                        Login to Account
                    </button>
                </form>

            </div>

            <!-- MOBILE OTP LOGIN -->
            <div id="phonePanel" class="panel">

                <div id="phoneSection">

                    <label>Registered Mobile Number</label>

                    <input type="tel" id="phone"
                           maxlength="10" inputmode="numeric"
                           placeholder="Enter 10-digit mobile number">

                    <button type="button" class="login-btn"
                            onclick="sendOtp()">
                        Send OTP
                    </button>

                </div>

                <div id="otpSection">

                    <label>Enter OTP</label>

                    <input type="text" id="otp"
                           maxlength="6" inputmode="numeric"
                           placeholder="Enter OTP">

                    <button type="button" class="login-btn"
                            onclick="verifyOtp()">
                        Verify OTP & Login
                    </button>

                </div>

                <p id="phoneMessage" class="message"></p>

            </div>

            <p id="loginMessage" class="message"></p>

            <div class="signup">
                Don't have an account?
                <a href="${pageContext.request.contextPath}/signup.jsp">
                    Create Account
                </a>
            </div>

        </div>
    </section>

</div>

<footer>
    © 2026 CraveKart. All Rights Reserved.
</footer>

<script>
const contextPath = '${pageContext.request.contextPath}';

function showTab(tab) {
    document.getElementById("emailPanel").classList.toggle(
        "active", tab === "email"
    );

    document.getElementById("phonePanel").classList.toggle(
        "active", tab === "phone"
    );

    document.getElementById("emailTab").classList.toggle(
        "active", tab === "email"
    );

    document.getElementById("phoneTab").classList.toggle(
        "active", tab === "phone"
    );
}

async function sendOtp() {
    const phone = document.getElementById("phone").value.trim();
    const message = document.getElementById("phoneMessage");

    if (!/^[0-9]{10}$/.test(phone)) {
        message.textContent = "Enter a valid 10-digit number.";
        return;
    }

    message.textContent = "Sending OTP...";

    try {
        const response = await fetch(contextPath + "/sendOtp", {
            method: "POST",
            headers: {
                "Content-Type": "application/x-www-form-urlencoded"
            },
            body: "phone=" + encodeURIComponent(phone)
        });

        const result = await response.text();

        if (response.ok && result.trim() === "OTP_SENT") {
            document.getElementById("phoneSection").style.display = "none";
            document.getElementById("otpSection").style.display = "block";
            message.textContent = "OTP sent successfully.";
        } else {
            message.textContent = result;
        }

    } catch (error) {
        message.textContent = "Unable to send OTP.";
    }
}

function verifyOtp() {
    const otp = document.getElementById("otp").value.trim();
    const message = document.getElementById("phoneMessage");

    if (!/^[0-9]{4,9}$/.test(otp)) {
        message.textContent = "Enter a valid OTP.";
        return;
    }

    const form = document.createElement("form");
    form.method = "POST";
    form.action = contextPath + "/verifyOtp";

    const input = document.createElement("input");
    input.type = "hidden";
    input.name = "otp";
    input.value = otp;

    form.appendChild(input);
    document.body.appendChild(form);
    form.submit();
}

const params = new URLSearchParams(window.location.search);

if (params.has("error")) {
    const errors = {
        empty: "Please enter your email and password.",
        invalid: "Invalid email or password.",
        role: "Your account role is not valid.",
        invalidOtp: "Invalid or expired OTP.",
        otpService: "OTP verification failed."
    };

    document.getElementById("loginMessage").textContent =
        errors[params.get("error")] || "Login failed.";
}
</script>

</body>
</html>

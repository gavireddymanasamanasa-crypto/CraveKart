
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CraveKart - Sign Up</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    min-height: 100vh;
    background: #fff7ef;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 25px;
}

.main-container {
    width: 100%;
    max-width: 1050px;
    min-height: 650px;
    display: flex;
    background: white;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 10px 35px rgba(0,0,0,0.12);
}

/* LEFT SIDE */

.left-section {
    width: 42%;
    background: linear-gradient(145deg, #f15a24, #ff9b45);
    color: white;
    padding: 55px 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.logo {
    font-size: 34px;
    font-weight: bold;
    margin-bottom: 35px;
}

.left-section h1 {
    font-size: 38px;
    line-height: 1.3;
    margin-bottom: 20px;
}

.left-section p {
    font-size: 16px;
    line-height: 1.8;
    color: #fff4e9;
}

.food-icon {
    font-size: 85px;
    margin-top: 35px;
}

/* RIGHT SIDE */

.right-section {
    width: 58%;
    padding: 40px 55px;
}

.right-section h2 {
    color: #292929;
    font-size: 29px;
    margin-bottom: 8px;
}

.subtitle {
    color: #888;
    margin-bottom: 25px;
    font-size: 14px;
}

.form-group {
    margin-bottom: 15px;
}

label {
    display: block;
    color: #444;
    font-size: 14px;
    font-weight: bold;
    margin-bottom: 7px;
}

input, textarea, select {
    width: 100%;
    padding: 12px 14px;
    border: 1px solid #ddd;
    border-radius: 8px;
    font-size: 14px;
    outline: none;
    background: #fff;
}

input:focus, textarea:focus, select:focus {
    border-color: #f15a24;
}

textarea {
    resize: vertical;
    min-height: 65px;
}

.signup-btn {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 8px;
    background: #f15a24;
    color: white;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 8px;
}

.signup-btn:hover {
    background: #d94b1c;
}

.login-link {
    text-align: center;
    margin-top: 20px;
    color: #777;
    font-size: 14px;
}

.login-link a {
    color: #f15a24;
    font-weight: bold;
    text-decoration: none;
}

/* MOBILE VIEW */

@media(max-width: 750px) {
    .main-container {
        flex-direction: column;
    }

    .left-section,
    .right-section {
        width: 100%;
    }

    .left-section {
        padding: 35px;
    }

    .left-section h1 {
        font-size: 28px;
    }

    .right-section {
        padding: 30px 25px;
    }
}
</style>
</head>

<body>

<div class="main-container">

    <!-- LEFT SECTION -->

    <div class="left-section">

        <div class="logo">🍴 CraveKart</div>

        <h1>Good Food.<br>Good Mood.</h1>

        <p>
            Discover delicious meals and get your
            favourite food delivered right to your door.
            Join CraveKart and enjoy every bite!
        </p>

        <div class="food-icon">🍕 🍔 🍟</div>

    </div>

    <!-- RIGHT SECTION -->

    <div class="right-section">

        <h2>Create Account</h2>

        <p class="subtitle">
            Sign up to get started with CraveKart.
        </p>
<form action="${pageContext.request.contextPath}/SingupServlet"
      method="post">

            <div class="form-group">
                <label>Username</label>
                <input type="text"
                       name="username"
                       placeholder="Enter your username"
                       required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email"
                       name="email"
                       placeholder="Enter your email"
                       required>
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password"
                       name="password"
                       placeholder="Create a password"
                       minlength="8"
                       required>
            </div>

            <div class="form-group">
                <label>Address</label>
                <textarea name="address"
                          placeholder="Enter your delivery address"
                          required></textarea>
            </div>
            

            <div class="form-group">
                <label>Role</label>
                <select name="role" required>
                    <option value="">Select your role</option>
                    <option value="CUSTOMER">Customer</option>
                    <option value="User">User</option>
                    <option value="SUPER_ADMIN">Super Admin</option>
                </select>
            </div>

            <button type="submit" class="signup-btn">
                Create Account
            </button>

        </form>

        <p class="login-link">
            Already have an account?
            <a href="${pageContext.request.contextPath}/login.jsp">
                Login
            </a>
        </p>

    </div>

</div>

</body>
</html>

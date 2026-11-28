
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login | SAS Gated Community</title>

<style>

/* Global Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
    font-weight: 400;
}

/* Body */
body {
    font-family: Arial, sans-serif;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 30px 20px;

    background:
        radial-gradient(circle at 10% 15%, #FBE5D7 0%, transparent 32%),
        radial-gradient(circle at 90% 85%, #F8E3D8 0%, transparent 30%),
        #FFF8F3;

    color: #754B38;
}

/* Main Container */
.wrap {
    width: 100%;
    max-width: 1000px;
    min-height: 570px;
    display: flex;
    overflow: hidden;
    border-radius: 24px;
    background: #FFFFFF;
    border: 1px solid #F0DFD3;
    box-shadow: 0 25px 70px rgba(130, 82, 53, 0.12);
}

/* Left Branding Panel */
.panel {
    flex: 1.1;
    padding: 45px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    background: linear-gradient(145deg, #F9D9C5, #F4BE9F);
    position: relative;
    overflow: hidden;
}

.panel::before {
    content: "";
    position: absolute;
    width: 280px;
    height: 280px;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.25);
    filter: blur(35px);
    top: -110px;
    right: -90px;
}

.panel::after {
    content: "";
    position: absolute;
    width: 220px;
    height: 220px;
    border-radius: 50%;
    background: rgba(224, 128, 85, 0.12);
    filter: blur(40px);
    bottom: -100px;
    left: -80px;
}

/* Brand Title */
.brand-title {
    font-family: Arial, sans-serif;
    font-size: 30px;
    font-weight: 400;
    color: #754B38;
    margin-bottom: 12px;
    position: relative;
    z-index: 1;
}

.brand-title span {
    color: #BD704C;
    font-weight: 400;
}

/* Brand Subtitle */
.brand-sub {
    font-size: 14px;
    line-height: 1.8;
    color: #865E49;
    margin-bottom: 30px;
    position: relative;
    z-index: 1;
}

/* Hero Image */
.hero {
    position: relative;
    border-radius: 18px;
    overflow: hidden;
    border: 4px solid rgba(255,255,255,0.65);
    box-shadow: 0 15px 35px rgba(120, 70, 40, 0.15);
    z-index: 1;
}

.hero img {
    display: block;
    width: 100%;
    height: 260px;
    object-fit: cover;
}

/* Panel Footer */
.panel-footer {
    margin-top: 25px;
    color: #86573F;
    font-size: 11px;
    letter-spacing: 1.5px;
    font-weight: 400;
    position: relative;
    z-index: 1;
}

/* Right Login Card */
.card {
    flex: 0.9;
    padding: 55px 45px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    background: #FFFFFF;
}

/* Login Tag */
.login-tag {
    display: inline-block;
    width: fit-content;
    color: #D68159;
    background: #FFF0E7;
    padding: 7px 13px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 400;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    margin-bottom: 18px;
}

/* Heading */
.card h2 {
    font-family: Arial, sans-serif;
    font-size: 34px;
    font-weight: 400;
    margin-bottom: 10px;
    color: #754B38;
}

/* Description */
.card p {
    color: #A38B7B;
    font-size: 14px;
    line-height: 1.7;
    margin-bottom: 35px;
}

/* Form Labels */
label {
    display: block;
    color: #795541;
    font-size: 13px;
    font-weight: 400;
    margin-bottom: 9px;
}

/* Input Fields */
input[type="text"],
input[type="password"] {
    width: 100%;
    padding: 14px 15px;
    background: #FFFAF6;
    border: 1px solid #EEDDD1;
    border-radius: 10px;
    color: #684B3B;
    font-family: Arial, sans-serif;
    font-size: 14px;
    font-weight: 400;
    outline: none;
    transition: 0.3s;
    margin-bottom: 22px;
}

input::placeholder {
    color: #B9A394;
}

input:focus {
    background: #FFFFFF;
    border-color: #E99469;
    box-shadow: 0 0 0 4px rgba(233, 148, 105, 0.13);
}

/* Password Field */
.field {
    position: relative;
    margin-bottom: 25px;
}

.field input {
    padding-right: 65px;
    margin-bottom: 0;
}

/* Show / Hide Button */
.toggle {
    position: absolute;
    right: 14px;
    top: 50%;
    transform: translateY(-50%);
    border: none;
    background: none;
    color: #D77F55;
    font-family: Arial, sans-serif;
    font-size: 12px;
    font-weight: 400;
    cursor: pointer;
}

.toggle:hover {
    color: #A95E3B;
}

/* Submit Button */
.btn {
    width: 100%;
    padding: 15px;
    border: none;
    border-radius: 11px;
    color: #FFFFFF;
    font-family: Arial, sans-serif;
    font-size: 14px;
    font-weight: 400;
    letter-spacing: 0.8px;
    cursor: pointer;
    background: linear-gradient(105deg, #E99469, #E5A17F);
    box-shadow: 0 8px 22px rgba(221, 132, 88, 0.2);
    transition: all 0.3s ease;
}

.btn:hover {
    transform: translateY(-2px);
    background: linear-gradient(105deg, #D98259, #E99469);
    box-shadow: 0 12px 28px rgba(221, 132, 88, 0.3);
}

/* Footer */
.foot {
    text-align: center;
    font-size: 13px;
    color: #A38B7B;
    margin-top: 25px;
}

.foot a {
    color: #D68159;
    font-weight: 400;
    text-decoration: none;
}

.foot a:hover {
    color: #A95E3B;
    text-decoration: underline;
}

/* Copyright */
.copyright {
    text-align: center;
    margin-top: 35px;
    font-size: 11px;
    color: #B7A69A;
}

/* Responsive Design */
@media (max-width: 750px) {

    body {
        padding: 15px;
    }

    .wrap {
        max-width: 480px;
        flex-direction: column;
    }

    .panel {
        padding: 30px;
    }

    .hero img {
        height: 190px;
    }

    .card {
        padding: 35px 30px;
    }

    .card h2 {
        font-size: 29px;
    }
}

@media (max-width: 380px) {

    .panel,
    .card {
        padding: 25px 20px;
    }

    .brand-title {
        font-size: 25px;
    }
}

</style>
</head>

<body>

<div class="wrap">

    <!-- Left Branding Panel -->

    <div class="panel">

        <div class="brand-title">
            SAS <span>Gated Community</span>
        </div>

        <div class="brand-sub">
            Smart Community Management<br>
            Complaint Tracker — Secure access for Residents &amp; Admins.
        </div>

        <div class="hero">
            <img src="images/SAS.jpg" alt="SAS Gated Community">
        </div>

        <div class="panel-footer">
            SECURE ACCESS • SMART LIVING • BETTER COMMUNITY
        </div>

    </div>

    <!-- Right Login Form -->

    <div class="card">

        <div class="login-tag">MEMBER PORTAL</div>

        <h2>Welcome Back</h2>

        <p>
            Sign in to your account and stay connected
            with your community.
        </p>

        <form action="login" method="post">

            <label for="username">Username</label>

            <input
                type="text"
                id="username"
                name="username"
                placeholder="Enter your username"
                autocomplete="username"
                required
            >

            <label for="password">Password</label>

            <div class="field">

                <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="Enter your password"
                    autocomplete="current-password"
                    required
                >

                <button
                    type="button"
                    class="toggle"
                    id="showBtn">
                    Show
                </button>

            </div>

            <button class="btn" type="submit">
                SIGN IN →
            </button>

            <div class="foot">
                Don't have an account?
                <a href="signup.jsp">Sign Up</a>
            </div>

            <div class="copyright">
                &copy; 2026 SAS Gated Community. All rights reserved.
            </div>

        </form>

    </div>

</div>

<script>

// Show / Hide Password

const passwordInput = document.getElementById("password");
const showBtn = document.getElementById("showBtn");

showBtn.addEventListener("click", function() {

    const isHidden = passwordInput.type === "password";

    passwordInput.type = isHidden ? "text" : "password";

    showBtn.textContent = isHidden ? "Hide" : "Show";

});

</script>

</body>
</html>





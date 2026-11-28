
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Sign Up | SAS Gated Community</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
    font-weight: 400;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 25px;
    background:
        radial-gradient(circle at top left, #FBE5D7, transparent 40%),
        radial-gradient(circle at bottom right, #F8E3D8, transparent 40%),
        #FFF8F3;
}

/* Main container */
.container {
    width: 100%;
    max-width: 1000px;
    min-height: 620px;
    display: flex;
    background: #FFFFFF;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 15px 45px rgba(117, 75, 56, 0.13);
}

/* Left section */
.left-section {
    width: 42%;
    background: linear-gradient(145deg, #F9D9C5, #F4BE9F);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    padding: 40px;
    text-align: center;
    color: #754B38;
}

.logo {
    font-size: 38px;
    margin-bottom: 8px;
    letter-spacing: 1px;
}

.logo span {
    display: block;
    font-size: 19px;
    margin-top: 5px;
}

.left-section p {
    font-size: 14px;
    line-height: 1.7;
    color: #865E49;
    margin-top: 18px;
}

.community-image {
    width: 220px;
    height: 180px;
    object-fit: cover;
    border-radius: 15px;
    margin-top: 30px;
    border: 4px solid rgba(255,255,255,0.7);
}

.left-footer {
    margin-top: 35px;
    font-size: 10px;
    letter-spacing: 1px;
    color: #86573F;
}

/* Right section */
.right-section {
    width: 58%;
    padding: 45px 55px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.heading {
    font-size: 29px;
    color: #754B38;
    margin-bottom: 8px;
}

.subheading {
    font-size: 14px;
    color: #987663;
    margin-bottom: 30px;
    line-height: 1.5;
}

/* Form */
.form-group {
    margin-bottom: 18px;
}

.form-row {
    display: flex;
    gap: 15px;
}

.form-row .form-group {
    width: 50%;
}

label {
    display: block;
    font-size: 13px;
    color: #86573F;
    margin-bottom: 8px;
}

input {
    width: 100%;
    height: 45px;
    padding: 0 14px;
    border: 1px solid #EEDDD1;
    border-radius: 8px;
    background: #FFFAF6;
    color: #754B38;
    font-size: 14px;
    outline: none;
    transition: 0.2s;
}

input:focus {
    border-color: #D68159;
    box-shadow: 0 0 0 3px rgba(214, 129, 89, 0.13);
}

input::placeholder {
    color: #B99C8B;
}

/* Button */
.signup-btn {
    width: 100%;
    height: 47px;
    border: none;
    border-radius: 8px;
    background: linear-gradient(105deg, #E99469, #E5A17F);
    color: white;
    font-size: 15px;
    cursor: pointer;
    transition: 0.3s;
    margin-top: 5px;
}

.signup-btn:hover {
    background: linear-gradient(105deg, #D98259, #E99469);
}

/* Login link */
.login-link {
    text-align: center;
    margin-top: 22px;
    font-size: 13px;
    color: #987663;
}

.login-link a {
    color: #BD704C;
    text-decoration: none;
}

.login-link a:hover {
    text-decoration: underline;
}

/* Responsive design */
@media (max-width: 750px) {
    .container {
        flex-direction: column;
        max-width: 480px;
    }

    .left-section {
        width: 100%;
        padding: 30px 20px;
    }

    .community-image {
        width: 160px;
        height: 110px;
        margin-top: 20px;
    }

    .left-footer {
        margin-top: 20px;
    }

    .right-section {
        width: 100%;
        padding: 35px 25px;
    }
}

@media (max-width: 380px) {
    .form-row {
        flex-direction: column;
        gap: 0;
    }

    .form-row .form-group {
        width: 100%;
    }

    .right-section {
        padding: 30px 20px;
    }
}
</style>
</head>

<body>

<div class="container">

    <!-- Left branding section -->
    <div class="left-section">

        <div class="logo">
            SAS
            <span>Gated Community</span>
        </div>

        <p>
            Smart Community Management<br>
            Join your community and enjoy secure,
            connected living.
        </p>

        <img src="images/SAS.jpg"
             alt="SAS Gated Community"
             class="community-image">

        <div class="left-footer">
            SECURE ACCESS • SMART LIVING • BETTER COMMUNITY
        </div>

    </div>

    <!-- Signup form section -->
    <div class="right-section">

        <h2 class="heading">Create Account</h2>

        <p class="subheading">
            Register to access your SAS Gated Community account.
        </p>

        <form action="signup" method="post">

            <div class="form-group">
                <label for="username">Username</label>
                <input type="text"
                       id="username"
                       name="username"
                       placeholder="Enter your username"
                       required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password"
                       id="password"
                       name="password"
                       placeholder="Create a password"
                       minlength="6"
                       required>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email"
                       id="email"
                       name="email"
                       placeholder="Enter your email address"
                       required>
            </div>

            <div class="form-row">

                <div class="form-group">
                    <label for="fullname">Full Name</label>
                    <input type="text"
                           id="fullname"
                           name="fullname"
                           placeholder="Full name"
                           required>
                </div>

                <div class="form-group">
                    <label for="phone">Phone Number</label>
                    <input type="tel"
                           id="phone"
                           name="phone"
                           placeholder="10-digit number"
                           pattern="[0-9]{10}"
                           maxlength="10"
                           required>
                </div>

            </div>

            <button type="submit" class="signup-btn">
                Create Account
            </button>

        </form>

        <div class="login-link">
            Already have an account?
            <a href="index.jsp">Login</a>
        </div>

    </div>

</div>

</body>
</html>




<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Dashboard | SAS Gated Community</title>

<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    font-weight: 400;
}

body {
    min-height: 100vh;
    background:
        radial-gradient(circle at top left, #FBE5D7, transparent 40%),
        radial-gradient(circle at bottom right, #F8E3D8, transparent 40%),
        #FFF8F3;
    color: #754B38;
}

/* Navigation bar */
.navbar {
    width: 100%;
    background: linear-gradient(105deg, #E99469, #E5A17F);
    color: #FFFFFF;
    padding: 18px 35px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 4px 15px rgba(117, 75, 56, 0.12);
}

.site-name {
    font-size: 21px;
    color: #FFFFFF;
}

.navbar .right {
    display: flex;
    align-items: center;
    gap: 20px;
}

.welcome {
    font-size: 14px;
    color: #FFFFFF;
}

.logout-btn {
    padding: 9px 17px;
    background: #FFFFFF;
    color: #BD704C;
    border: 1px solid #FFFFFF;
    border-radius: 7px;
    font-size: 13px;
    cursor: pointer;
    text-decoration: none;
    transition: 0.3s;
}

.logout-btn:hover {
    background: #FFF1E8;
    color: #A85E3D;
}

/* Main content */
.content {
    max-width: 1050px;
    margin: 0 auto;
    padding: 55px 30px;
}

.content h2 {
    font-size: 26px;
    color: #754B38;
    margin-bottom: 10px;
}

.subtitle {
    font-size: 14px;
    color: #987663;
    margin-bottom: 35px;
    line-height: 1.6;
}

/* Dashboard cards */
.cards {
    display: flex;
    gap: 22px;
    flex-wrap: wrap;
}

.card {
    flex: 1;
    min-width: 230px;
    background: #FFFFFF;
    border: 1px solid #EEDDD1;
    border-radius: 13px;
    padding: 28px 25px;
    box-shadow: 0 8px 25px rgba(117, 75, 56, 0.07);
    transition: transform 0.25s, box-shadow 0.25s;
}

.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 13px 30px rgba(117, 75, 56, 0.13);
}

.card-icon {
    width: 45px;
    height: 45px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 10px;
    background: #FFF0E7;
    color: #BD704C;
    font-size: 21px;
    margin-bottom: 20px;
}

.card h3 {
    font-size: 17px;
    color: #754B38;
    margin-bottom: 12px;
}

.card p {
    font-size: 13px;
    color: #987663;
    line-height: 1.7;
    min-height: 45px;
    margin-bottom: 20px;
}

/* Buttons */
.btn {
    display: inline-block;
    padding: 10px 19px;
    background: linear-gradient(105deg, #E99469, #E5A17F);
    color: #FFFFFF;
    border: none;
    border-radius: 7px;
    font-size: 13px;
    cursor: pointer;
    text-decoration: none;
    transition: 0.3s;
}

.btn:hover {
    background: linear-gradient(105deg, #D98259, #E99469);
}

.footer {
    text-align: center;
    padding: 25px 15px;
    color: #B99C8B;
    font-size: 11px;
    letter-spacing: 1px;
}

/* Responsive design */
@media (max-width: 650px) {
    .navbar {
        padding: 16px 18px;
        flex-direction: column;
        gap: 14px;
        align-items: flex-start;
    }

    .navbar .right {
        width: 100%;
        justify-content: space-between;
    }

    .content {
        padding: 35px 20px;
    }

    .content h2 {
        font-size: 22px;
    }

    .card {
        min-width: 100%;
    }
}
</style>
</head>

<body>

<!-- Navigation bar -->
<div class="navbar">

    <div class="site-name">
        SAS Gated Community
    </div>

    <div class="right">

        <div class="welcome">
            Welcome, <%= session.getAttribute("username") %>
        </div>

        <a class="logout-btn" href="logout">
            Logout
        </a>

    </div>

</div>

<!-- Dashboard content -->
<div class="content">

    <h2>Welcome to Your Dashboard</h2>

    <p class="subtitle">
        Manage your community complaints and track their progress
        from one place.
    </p>

    <div class="cards">

        <!-- Card 1 -->
        <div class="card">

            <div class="card-icon">+</div>

            <h3>Submit a Complaint</h3>

            <p>
                Raise a new issue and provide its location
                and relevant details.
            </p>

            <form action="submitComplaint.jsp" method="get">
                <button class="btn" type="submit">
                    Open Form
                </button>
            </form>

        </div>

        <!-- Card 2 -->
        <div class="card">

            <div class="card-icon">☰</div>

            <h3>View My Complaints</h3>

            <p>
                View all the complaints you have submitted
                and check their current statuses.
            </p>

            <form action="viewServlet" method="get">
                <button class="btn" type="submit">
                    View List
                </button>
            </form>

        </div>

        <!-- Card 3 -->
        <div class="card">

            <div class="card-icon">✓</div>

            <h3>Solved Complaints</h3>

            <p>
                Browse complaints that have been resolved
                by the community administration.
            </p>

            <form action="solvedServlet" method="get">
                <button class="btn" type="submit">
                    See Solved
                </button>
            </form>

        </div>

    </div>

</div>

<!-- Footer -->
<div class="footer">
    SAS GATED COMMUNITY • SMART LIVING • BETTER COMMUNITY
</div>

</body>
</html>

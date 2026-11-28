
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Submit Complaint | SAS Gated Community</title>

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
    max-width: 650px;
    margin: 45px auto;
    padding: 0 20px;
}

/* Complaint form card */
.card {
    background: #FFFFFF;
    border: 1px solid #EEDDD1;
    border-radius: 15px;
    padding: 38px;
    box-shadow: 0 10px 30px rgba(117, 75, 56, 0.09);
}

.card h2 {
    font-size: 25px;
    color: #754B38;
    margin-bottom: 10px;
}

.subtitle {
    font-size: 14px;
    color: #987663;
    line-height: 1.6;
    margin-bottom: 28px;
}

/* Form fields */
.form-group {
    margin-bottom: 19px;
}

label {
    display: block;
    font-size: 13px;
    color: #86573F;
    margin-bottom: 8px;
}

input[type="text"],
input[type="email"],
input[type="number"],
select,
textarea {
    width: 100%;
    padding: 12px 14px;
    border: 1px solid #EEDDD1;
    border-radius: 8px;
    font-size: 14px;
    color: #754B38;
    background: #FFFAF6;
    outline: none;
    transition: 0.2s;
}

input:focus,
select:focus,
textarea:focus {
    border-color: #D68159;
    box-shadow: 0 0 0 3px rgba(214, 129, 89, 0.13);
}

/* Read-only fields */
input[readonly] {
    background: #F8F1EC;
    color: #987663;
    cursor: not-allowed;
}

/* Dropdown */
select {
    cursor: pointer;
}

/* Complaint description */
textarea {
    resize: vertical;
    min-height: 125px;
    line-height: 1.5;
}

input::placeholder,
textarea::placeholder {
    color: #B99C8B;
}

/* Submit button */
.btn {
    width: 100%;
    padding: 13px 20px;
    background: linear-gradient(105deg, #E99469, #E5A17F);
    color: #FFFFFF;
    border: none;
    border-radius: 8px;
    font-size: 14px;
    cursor: pointer;
    transition: 0.3s;
    margin-top: 5px;
}

.btn:hover {
    background: linear-gradient(105deg, #D98259, #E99469);
}

/* Back link */
.back-link {
    display: block;
    text-align: center;
    margin-top: 22px;
    font-size: 13px;
    color: #BD704C;
    text-decoration: none;
}

.back-link:hover {
    color: #A85E3D;
    text-decoration: underline;
}

/* Footer */
.footer {
    text-align: center;
    padding: 20px;
    font-size: 11px;
    color: #B99C8B;
    letter-spacing: 1px;
}

/* Responsive layout */
@media (max-width: 600px) {
    .navbar {
        padding: 16px 18px;
        flex-direction: column;
        align-items: flex-start;
        gap: 14px;
    }

    .navbar .right {
        width: 100%;
        justify-content: space-between;
    }

    .content {
        margin: 25px auto;
    }

    .card {
        padding: 25px 20px;
    }

    .card h2 {
        font-size: 22px;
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

<!-- Complaint form -->
<div class="content">

    <div class="card">

        <h2>Submit a Complaint</h2>

        <p class="subtitle">
            Have an issue? Submit your complaint below.
            Our community administration will review it.
        </p>

        <form action="submitComplaintServlet" method="post">

            <div class="form-group">
                <label for="fullName">Full Name</label>

                <input type="text"
                       id="fullName"
                       name="fullName"
                       value="<%= session.getAttribute("fullName") %>"
                       readonly>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>

                <input type="email"
                       id="email"
                       name="email"
                       value="<%= session.getAttribute("email") %>"
                       readonly>
            </div>

            <div class="form-group">
                <label for="phone">Phone</label>

                <input type="number"
                       id="phone"
                       name="phone"
                       value="<%= session.getAttribute("phone") %>"
                       readonly>
            </div>

            <div class="form-group">
                <label for="category">Complaint Category</label>

                <select id="category" name="category" required>
                    <option value="">-- Select Category --</option>
                    <option value="Service">Service</option>
                    <option value="Billing">Billing</option>
                    <option value="Technical">Technical</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-group">
                <label for="subject">Subject</label>

                <input type="text"
                       id="subject"
                       name="subject"
                       placeholder="Brief summary of your complaint"
                       required>
            </div>

            <div class="form-group">
                <label for="description">Complaint Details</label>

                <textarea id="description"
                          name="description"
                          placeholder="Describe your complaint in detail..."
                          required></textarea>
            </div>

            <button class="btn" type="submit">
                Submit Complaint
            </button>

        </form>

        <a class="back-link" href="userdashboard.jsp">
            &larr; Back to Dashboard
        </a>

    </div>

</div>

<div class="footer">
    SAS GATED COMMUNITY • SMART LIVING • BETTER COMMUNITY
</div>

</body>
</html>

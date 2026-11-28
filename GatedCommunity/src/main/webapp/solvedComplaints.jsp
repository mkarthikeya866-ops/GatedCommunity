
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>
<%@ page import="java.util.List" %>
<%@ page import="models.Complaint" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Solved Complaints - SAS Gated Community</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
            font-weight: 400;
        }

        body {
            background: #FFF8F3;
            color: #754B38;
            min-height: 100vh;
        }

        .navbar {
            background: linear-gradient(145deg, #F9D9C5, #F4BE9F);
            padding: 20px 45px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 3px 12px rgba(117, 75, 56, 0.08);
        }

        .logo {
            font-size: 23px;
            color: #754B38;
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 22px;
        }

        .welcome {
            color: #754B38;
            font-size: 14px;
        }

        .logout {
            text-decoration: none;
            color: white;
            background: #BD704C;
            padding: 10px 20px;
            border-radius: 7px;
            transition: 0.3s;
        }

        .logout:hover {
            background: #A95F3D;
        }

        .container {
            width: 92%;
            max-width: 1250px;
            margin: 45px auto;
        }

        .heading {
            margin-bottom: 25px;
        }

        .heading h2 {
            font-size: 27px;
            color: #86573F;
            margin-bottom: 8px;
        }

        .heading p {
            color: #A17B67;
            font-size: 14px;
        }

        .table-card {
            background: #FFFFFF;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(117, 75, 56, 0.07);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        th {
            background: #FBE5D7;
            color: #754B38;
            padding: 15px 12px;
            text-align: left;
            font-size: 14px;
            white-space: nowrap;
        }

        td {
            padding: 14px 12px;
            border-bottom: 1px solid #F1E5DD;
            color: #865E49;
            font-size: 13px;
            vertical-align: top;
        }

        tr:hover td {
            background: #FFFAF6;
        }

        .status {
            display: inline-block;
            background: #E5F3E8;
            color: #39734A;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
        }

        .empty {
            text-align: center;
            padding: 30px;
            color: #A17B67;
        }

        .back-btn {
            display: inline-block;
            margin-top: 25px;
            text-decoration: none;
            background: linear-gradient(105deg, #E99469, #E5A17F);
            color: white;
            padding: 11px 22px;
            border-radius: 7px;
            transition: 0.3s;
        }

        .back-btn:hover {
            background: linear-gradient(105deg, #D98259, #E99469);
        }

        @media(max-width: 650px) {
            .navbar {
                padding: 18px;
                flex-direction: column;
                gap: 15px;
            }

            .nav-right {
                flex-wrap: wrap;
                justify-content: center;
            }

            .container {
                width: 95%;
                margin: 25px auto;
            }

            .table-card {
                padding: 15px;
            }
        }
    </style>
</head>

<body>

    <div class="navbar">
        <div class="logo">SAS Gated Community</div>

        <div class="nav-right">
            <span class="welcome">
                Welcome, <%= session.getAttribute("username") %>
            </span>

            <a href="logout" class="logout">Logout</a>
        </div>
    </div>

    <div class="container">

        <div class="heading">
            <h2>Solved Complaints</h2>
            <p>View all complaints that have been successfully resolved.</p>
        </div>

        <div class="table-card">

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User ID</th>
                        <th>Category</th>
                        <th>Subject</th>
                        <th>Description</th>
                        <th>Status</th>
                        <th>Created At</th>
                    </tr>
                </thead>

                <tbody>
                    <%
                        List<Complaint> complaints =
                            (List<Complaint>) request.getAttribute("list");

                        if (complaints != null && !complaints.isEmpty()) {
                            for (Complaint complaint : complaints) {
                    %>

                    <tr>
                        <td><%= complaint.getCompId() %></td>
                        <td><%= complaint.getUserId() %></td>
                        <td><%= complaint.getCategory() %></td>
                        <td><%= complaint.getSubject() %></td>
                        <td><%= complaint.getDescription() %></td>
                        <td>
                            <span class="status">
                                <%= complaint.getStatus() %>
                            </span>
                        </td>
                        <td><%= complaint.getCreatedAt() %></td>
                    </tr>

                    <%
                            }
                        } else {
                    %>

                    <tr>
                        <td colspan="7" class="empty">
                            No solved complaints found.
                        </td>
                    </tr>

                    <%
                        }
                    %>
                </tbody>
            </table>

        </div>

        <a href="userdashboard.jsp" class="back-btn">
            Back to Dashboard
        </a>

    </div>

</body>
</html>



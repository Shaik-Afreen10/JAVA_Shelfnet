<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>
<%
    // Prevent caching (important for logout/back button)
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires",0);

    // Get current session, do NOT create new one
    HttpSession sessionObj = request.getSession(false);
    if(sessionObj == null || sessionObj.getAttribute("userEmail") == null){
%>
        <script>
            window.location.replace("login.jsp");
        </script>
<%
        return;
    }

    // Validate Admin
    String userEmail = (String) sessionObj.getAttribute("userEmail");
    String typeUser = (String) sessionObj.getAttribute("typeUser");

    if(userEmail == null || typeUser == null || !typeUser.equalsIgnoreCase("Admin")){
        session.setAttribute("err", "Access denied! Please login as Admin.");
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - ShelfNet</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        body { font-family: Georgia, serif; background-color: #f3e5ab; margin: 0; }
        .dashboard-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
            margin: 30px 20px;
        }
        .card {
            background-color: #fff8dc;
            padding: 30px;
            width: 250px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            text-align: center;
            transition: transform 0.3s;
        }
        .card:hover { transform: scale(1.05); }
        .card a {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background: linear-gradient(135deg, #deb887, #a0522d);
            color: #fff8dc;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
        }
        .card a:hover {
            background: linear-gradient(135deg, #a0522d, #deb887);
            color: #3e2723;
        }
        .logout {
            position: fixed;
            top: 20px;
            right: 20px;
            padding: 10px 20px;
            background: #e74c3c;
            color: #fff;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
        }
        .logout:hover { background: #c0392b; }
        .welcome {
            text-align: center;
            margin: 30px;
            font-size: 22px;
        }
    </style>
</head>
<body>

<a href="logout.jsp" class="logout">Logout</a>

<div class="welcome">
    Welcome, <strong><%= userEmail %></strong>! You are logged in as <strong>Admin</strong>.
</div>

<div class="dashboard-container">
    <div class="card">
        <h3>Manage Users</h3>
        <a href="manageUsers.jsp">Go</a>
    </div>
    <div class="card">
        <h3>View Reports</h3>
        <a href="reports.jsp">Go</a>
    </div>
    <div class="card">
        <h3>Add Books</h3>
        <a href="addBooks.jsp">Go</a>
    </div>
    <div class="card">
        <h3>All Books</h3>
        <a href="viewBooks.jsp">Go</a>
    </div>
    <div class="card">
        <h3>Other Settings</h3>
        <a href="settings.jsp">Go</a>
    </div>
</div>

</body>
</html>

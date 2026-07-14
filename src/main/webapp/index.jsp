<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Check if user is logged in, redirect to welcome page
    HttpSession sessionObj = request.getSession(false);
    if(sessionObj != null && sessionObj.getAttribute("userEmail") != null){
        response.sendRedirect("welcome.jsp");
        return;
    }
%>

<%@ include file="header.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Welcome to ShelfNet</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        body { background-color: #f3e5ab; color: #3e2723; font-family: 'Georgia', serif; text-align: center; padding-top: 100px; margin: 0; }
        h1 {
            font-size: 50px;
            background: linear-gradient(to right, #8B4513, #D2B48C);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 50px;
            font-weight: bold;
            text-shadow: 1px 1px 2px #654321;
        }
        .btn {
            padding: 15px 35px;
            margin: 20px;
            font-size: 18px;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: 0.3s;
            background: linear-gradient(135deg, #a0522d, #deb887);
            color: #fff8dc;
            box-shadow: 2px 2px 6px rgba(50, 25, 0, 0.4);
        }
        .btn:hover { background: linear-gradient(135deg, #deb887, #a0522d); transform: scale(1.05); }
        footer { margin-top: 80px; color: #5c4033; font-size: 14px; }
    </style>
</head>
<body>
    <h1>Welcome to ShelfNet</h1>
    <a href="login.jsp"><button class="btn">Login</button></a>
    <a href="register.jsp"><button class="btn">Register</button></a>
    <footer>© 2025 ShelfNet Library — Where Stories Live Forever 📚</footer>
</body>
</html>

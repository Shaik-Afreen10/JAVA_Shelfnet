<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="header.jsp" %>

<%
    // Prevent caching
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires",0);

    // Session check
    HttpSession sessionObj = request.getSession(false);
    if(sessionObj == null || sessionObj.getAttribute("userEmail") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String userEmail = sessionObj.getAttribute("userEmail").toString();
    String typeUser = sessionObj.getAttribute("typeUser").toString();

    // Only Admin access
    if(!typeUser.equalsIgnoreCase("Admin")) {
        session.setAttribute("err", "Access denied! Please login as Admin.");
        response.sendRedirect("login.jsp");
        return;
    }

    String msg = "";
    if(request.getMethod().equalsIgnoreCase("POST")) {
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String year = request.getParameter("publishedYear");
        String copies = request.getParameter("availableCopies");

        Connection conn = null;
        PreparedStatement ps = null;
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "HR", "hr");
            String sql = "INSERT INTO books (TITLE, AUTHOR, CATEGORY, DESCRIPTION, PUBLISHED_YEAR, AVAILABLE_COPIES) VALUES (?,?,?,?,?,?)";
            ps = conn.prepareStatement(sql);
            ps.setString(1, title);
            ps.setString(2, author);
            ps.setString(3, category);
            ps.setString(4, description);
            ps.setInt(5, Integer.parseInt(year));
            ps.setInt(6, Integer.parseInt(copies));
            int i = ps.executeUpdate();
            if(i > 0) msg = "Book added successfully!";
        } catch(Exception e){
            msg = "Error: " + e.getMessage();
            e.printStackTrace();
        } finally {
            if(ps != null) try { ps.close(); } catch(Exception e){}
            if(conn != null) try { conn.close(); } catch(Exception e){}
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Book - Admin</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        body { font-family: 'Georgia', serif; background-color: #f3e5ab; color: #3e2723; padding:20px; text-align:center; }

        h2 {
            font-size: 36px;
            margin-bottom: 20px;
            background: linear-gradient(to right, #8B4513, #D2B48C);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 1px 1px 2px #654321;
        }

        form {
            background-color: #fff8dc;
            padding:30px;
            border-radius:15px;
            display:inline-block;
            box-shadow:0 5px 15px rgba(0,0,0,0.2);
        }

        input, textarea {
            width: 300px;
            padding:10px;
            margin:10px 0;
            border-radius:8px;
            border:1px solid #a0522d;
            font-size:16px;
        }

        .btn {
            padding:12px 25px;
            margin:15px 5px;
            font-weight:bold;
            border:none;
            border-radius:10px;
            cursor:pointer;
            background: linear-gradient(135deg,#a0522d,#deb887);
            color:#fff8dc;
            box-shadow:2px 2px 6px rgba(50,25,0,0.4);
            transition:0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn:hover {
            background: linear-gradient(135deg,#deb887,#a0522d);
            transform:scale(1.05);
            color:#3e2723;
        }

        .message { margin:15px; font-weight:bold; color: green; }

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
    </style>
</head>
<body>

<a href="logout.jsp" class="logout">Logout</a>

<h2>Add New Book</h2>

<form method="post">
    <input type="text" name="title" placeholder="Title" required><br>
    <input type="text" name="author" placeholder="Author" required><br>
    <input type="text" name="category" placeholder="Category"><br>
    <textarea name="description" placeholder="Description"></textarea><br>
    <input type="number" name="publishedYear" placeholder="Published Year"><br>
    <input type="number" name="availableCopies" placeholder="Available Copies" value="1"><br>
    <input type="submit" value="Add Book" class="btn">
</form>

<% if(!msg.isEmpty()){ %>
    <div class="message"><%= msg %></div>
<% } %>

<a href="adminDashboard.jsp" class="btn">Back to Dashboard</a>

<footer>© 2025 ShelfNet Library — Where Stories Live Forever 📚</footer>

</body>
</html>

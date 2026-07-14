<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="header.jsp" %>

<%
    // Prevent caching to avoid back-button issues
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
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Books - Admin</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        body {
            font-family: 'Georgia', serif;
            background-color: #f3e5ab;
            color: #3e2723;
            margin: 0;
            padding: 20px;
            text-align: center;
        }

        h2 {
            font-size: 36px;
            background: linear-gradient(to right, #8B4513, #D2B48C);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 1px 1px 2px #654321;
            margin-bottom: 30px;
        }

        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background-color: #fff8dc;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        th, td {
            padding: 12px;
            border: 1px solid #a0522d;
            text-align: center;
        }

        th {
            background: linear-gradient(135deg, #a0522d, #deb887);
            color: #fff8dc;
        }

        tr:hover {
            background-color: #deb887;
        }

        .btn {
            padding: 12px 25px;
            margin: 20px 5px;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: 0.3s;
            background: linear-gradient(135deg, #a0522d, #deb887);
            color: #fff8dc;
            box-shadow: 2px 2px 6px rgba(50, 25, 0, 0.4);
            text-decoration: none;
            display: inline-block;
        }

        .btn:hover {
            background: linear-gradient(135deg, #deb887, #a0522d);
            transform: scale(1.05);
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

        footer {
            margin-top: 50px;
            color: #5c4033;
            font-size: 14px;
        }
    </style>
</head>
<body>

<a href="logout.jsp" class="logout">Logout</a>

<h2>All Books in Library</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Author</th>
        <th>Category</th>
        <th>Description</th>
        <th>Published Year</th>
        <th>Available Copies</th>
    </tr>

<%
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "HR", "hr");
        ps = conn.prepareStatement("SELECT ID, TITLE, AUTHOR, CATEGORY, DESCRIPTION, PUBLISHED_YEAR, AVAILABLE_COPIES FROM books ORDER BY TITLE");
        rs = ps.executeQuery();

        while(rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("ID") %></td>
        <td><%= rs.getString("TITLE") %></td>
        <td><%= rs.getString("AUTHOR") %></td>
        <td><%= rs.getString("CATEGORY") %></td>
        <td><%= rs.getString("DESCRIPTION") %></td>
        <td><%= rs.getInt("PUBLISHED_YEAR") %></td>
        <td><%= rs.getInt("AVAILABLE_COPIES") %></td>
    </tr>
<%
        }
    } catch(Exception e) {
        out.println("<tr><td colspan='7'>Error: " + e.getMessage() + "</td></tr>");
        e.printStackTrace();
    } finally {
        if(rs!=null) try{ rs.close(); } catch(Exception e){}
        if(ps!=null) try{ ps.close(); } catch(Exception e){}
        if(conn!=null) try{ conn.close(); } catch(Exception e){}
    }
%>
</table>

<a href="adminDashboard.jsp" class="btn">Back to Dashboard</a>

<footer>© 2025 ShelfNet Library — Where Stories Live Forever 📚</footer>
</body>
</html>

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
    <title>Manage Users - Admin</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        body { font-family: 'Georgia', serif; background-color: #f3e5ab; color: #3e2723; margin:0; padding: 20px; text-align: center; }

        h2 { font-size: 32px; margin-bottom: 30px; }

        table { width: 90%; margin: auto; border-collapse: collapse; background-color: #fff8dc; box-shadow: 0 5px 15px rgba(0,0,0,0.2); }
        th, td { padding: 12px; border: 1px solid #a0522d; text-align: center; }
        th { background: linear-gradient(135deg, #a0522d, #deb887); color: #fff8dc; }
        tr:hover { background-color: #deb887; }

        .back-btn, .logout {
            display: inline-block;
            padding: 10px 20px;
            margin: 20px 5px;
            font-weight: bold;
            border-radius: 8px;
            text-decoration: none;
            transition: 0.3s;
            color: #fff8dc;
        }

        .back-btn { background: linear-gradient(135deg, #deb887, #a0522d); }
        .back-btn:hover { background: linear-gradient(135deg, #a0522d, #deb887); color: #3e2723; }

        .logout {
            position: fixed;
            top: 20px;
            right: 20px;
            background: #e74c3c;
        }
        .logout:hover { background: #c0392b; }

        footer { margin-top: 50px; color: #5c4033; font-size: 14px; }
    </style>
</head>
<body>

<a href="logout.jsp" class="logout">Logout</a>

<h2>All Registered Users</h2>

<table>
    <tr>
        <th>Name</th>
        <th>Email</th>
        <th>Gender</th>
        <th>Interests</th>
        <th>Type</th>
        <th>Address</th>
    </tr>

<%
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "HR", "hr");

        String sql = "SELECT name, email, gender, interests, TypeUser, address FROM students ORDER BY name";
        ps = conn.prepareStatement(sql);
        rs = ps.executeQuery();

        while(rs.next()) {
%>
    <tr>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("gender") %></td>
        <td><%= rs.getString("interests") %></td>
        <td><%= rs.getString("TypeUser") %></td>
        <td><%= rs.getString("address") %></td>
    </tr>
<%
        }
    } catch(Exception e) {
        out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
        e.printStackTrace();
    } finally {
        if(rs!=null) try{ rs.close(); } catch(Exception e){}
        if(ps!=null) try{ ps.close(); } catch(Exception e){}
        if(conn!=null) try{ conn.close(); } catch(Exception e){}
    }
%>
</table>

<a href="adminDashboard.jsp" class="back-btn">Back to Dashboard</a>

<footer>© 2025 ShelfNet Library — Where Stories Live Forever 📚</footer>

</body>
</html>

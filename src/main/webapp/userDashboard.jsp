<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ include file="header.jsp" %>

<%
    // Prevent browser caching (back button issues)
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires",0);

    // Get current session, do NOT create a new one
    HttpSession sessionObj = request.getSession(false);
    if(sessionObj == null || sessionObj.getAttribute("userEmail") == null){
%>
        <script>
            window.location.replace("login.jsp");
        </script>
<%
        return;
    }

    String userEmail = sessionObj.getAttribute("userEmail").toString();
    String typeUser = sessionObj.getAttribute("typeUser").toString();

    // Only allow "User" type
    if(!typeUser.equalsIgnoreCase("User")){
        response.sendRedirect("adminDashboard.jsp");
        return;
    }

    String userName = "";

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    String dbURL = "jdbc:oracle:thin:@localhost:1521:xe";
    String dbUser = "HR";
    String dbPass = "hr";

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        // Get user's name
        ps = conn.prepareStatement("SELECT name FROM students WHERE email=?");
        ps.setString(1, userEmail);
        rs = ps.executeQuery();
        if(rs.next()) userName = rs.getString("name");
        rs.close(); ps.close();

        // Fetch all books
        ps = conn.prepareStatement("SELECT * FROM books ORDER BY title");
        rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard - ShelfNet</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        body { font-family: Georgia, serif; background-color: #fdf5e6; color: #3e2723; padding-top: 80px; text-align: center; }
        h1 { font-size: 36px; margin-bottom: 20px; }
        table { margin: auto; border-collapse: collapse; width: 90%; }
        th, td { border: 1px solid #a0522d; padding: 10px; text-align: left; }
        th { background-color: #deb887; }
        tr:nth-child(even){ background-color: #f3e5ab; }
        .btn { padding: 8px 16px; margin: 4px; font-weight: bold; border: none; border-radius: 8px; cursor: pointer; background: linear-gradient(135deg, #a0522d, #deb887); color: #fff8dc; transition: 0.3s; }
        .btn:hover { background: linear-gradient(135deg, #deb887, #a0522d); }
        .logout { position: fixed; top: 20px; right: 20px; padding: 10px 20px; background: #e74c3c; color: #fff; text-decoration: none; border-radius: 8px; font-weight: bold; }
        .logout:hover { background: #c0392b; }
        footer { margin-top: 40px; font-size: 14px; color: #5c4033; }
    </style>
</head>
<body>

<a href="logout.jsp" class="logout">Logout</a>

<h1>Welcome, <%= userName %>!</h1>

<h2>Available Books</h2>
<table>
    <tr>
        <th>Title</th>
        <th>Author</th>
        <th>Category</th>
        <th>Published Year</th>
        <th>Available Copies</th>
        <th>Action</th>
    </tr>

<%
        while(rs.next()){
%>
    <tr>
        <td><%= rs.getString("title") %></td>
        <td><%= rs.getString("author") %></td>
        <td><%= rs.getString("category") %></td>
        <td><%= rs.getInt("published_year") %></td>
        <td><%= rs.getInt("available_copies") %></td>
        <td>
            <a href="bookDetails.jsp?id=<%= rs.getInt("id") %>"><button class="btn">View Details</button></a>
        </td>
    </tr>
<%
        }
    } catch(Exception e){
        e.printStackTrace();
    } finally {
        if(rs != null) try{ rs.close(); } catch(Exception e){}
        if(ps != null) try{ ps.close(); } catch(Exception e){}
        if(conn != null) try{ conn.close(); } catch(Exception e){}
    }
%>
</table>

<footer>© 2025 ShelfNet Library — Explore Your Favorite Stories 📚</footer>
</body>
</html>

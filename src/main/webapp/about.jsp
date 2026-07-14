<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Prevent caching (important for browser back/forward)
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // Check session
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("login.jsp"); // redirect if not logged in
        return;
    }
%>

<%@ page import="java.sql.*" %>
<%@ include file="header.jsp" %>

<%
    // Ensure user is logged in
    String email = (String) session.getAttribute("userEmail");
    if(email == null){
        session.setAttribute("msg", "Please login first!");
        response.sendRedirect("login.jsp");
        return;
    }

    // Edit mode
    boolean editMode = "true".equals(request.getParameter("edit"));

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:xe","HR","hr"
        );

        ps = conn.prepareStatement("SELECT * FROM students WHERE email=?");
        ps.setString(1, email);
        rs = ps.executeQuery();

        if(rs.next()){
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About - ShelfNet</title>

<style>
    body { font-family: Georgia, serif; background-color: #f3e5ab; padding: 50px; text-align: center; }
    table { margin: 20px auto; border-collapse: collapse; width: 60%; background-color: #fff8dc; box-shadow: 0 4px 8px rgba(0,0,0,0.2); }
    th, td { padding: 12px; border: 1px solid #ccc; text-align: left; }
    th { background-color: #deb887; color: #3e2723; width: 40%; }
    input[type="text"], input[type="password"] { width: 100%; padding: 5px; border-radius: 5px; border: 1px solid #ccc; }
    button { padding: 6px 10px; border: none; border-radius: 5px; background-color: #a0522d; color: #fff8dc; cursor: pointer; font-weight: bold; margin-top: 2px; }
    button:hover { background-color: #deb887; color: #3e2723; }
    .msg { color: green; font-weight: bold; margin: 20px; }
    .error-msg { color: red; font-weight: bold; margin: 20px; }
    .welcome { text-align: center; font-size: 22px; margin-bottom: 30px; font-weight: bold; }
</style>
</head>
<body>

<div class="welcome">
    Welcome, <strong><%= rs.getString("name") %></strong>! You are logged in as <strong><%= rs.getString("TypeUser") %></strong>.
</div>

<% 
    String msg = (String) session.getAttribute("msg");
    if(msg != null){
%>
    <div class="msg"><%= msg %></div>
<%
        session.removeAttribute("msg");
    }
%>

<table>
<% if(!editMode){ %>
    <tr><th>Name</th><td><%= rs.getString("name") %></td></tr>
    <tr><th>Email</th><td><%= rs.getString("email") %></td></tr>
    <tr><th>Password</th><td>********</td></tr>
    <tr><th>Gender</th><td><%= rs.getString("gender") %></td></tr>
    <tr><th>Address</th><td><%= rs.getString("address") %></td></tr>
    <tr><th>Interests</th><td><%= rs.getString("interests") %></td></tr>
    <tr><th>Category</th><td><%= rs.getString("category") %></td></tr>
    <tr><th>TypeUser</th><td><%= rs.getString("TypeUser") %></td></tr>
    <tr><td colspan="2" style="text-align:center;">
        <a href="about.jsp?edit=true"><button>Update Profile</button></a>
    </td></tr>
<% } else { %>
    <form action="updateProfile.jsp" method="post">
        <!-- Example editable field -->
        <tr><th>Name</th>
            <td>
                <input type="text" name="name" value="<%= rs.getString("name") %>" required/>
                <input type="hidden" name="email" value="<%= email %>"/>
                <input type="hidden" name="field" value="name"/>
                <button type="submit">Update</button>
            </td>
        </tr>
        <tr><th>Password</th>
            <td>
                <input type="password" name="password" value="<%= rs.getString("password") %>" required/>
                <input type="hidden" name="email" value="<%= email %>"/>
                <input type="hidden" name="field" value="password"/>
                <button type="submit">Update</button>
            </td>
        </tr>
        <tr><td colspan="2" style="text-align:center;">
            <a href="about.jsp"><button type="button">Cancel Edit</button></a>
        </td></tr>
    </form>
<% } %>
</table>

</body>
</html>

<%
        } else {
%>
<div class="error-msg">
    <h3>No user data found!</h3>
    <p>Please <a href="login.jsp">login</a> again.</p>
</div>
<%
        }
%>

<%
    } catch(Exception e){
        e.printStackTrace();
%>
<div class="error-msg">
    <h3>Error fetching data!</h3>
</div>
<%
    } finally {
        if(rs != null) try{ rs.close(); } catch(Exception e){}
        if(ps != null) try{ ps.close(); } catch(Exception e){}
        if(conn != null) try{ conn.close(); } catch(Exception e){}
    }
%>

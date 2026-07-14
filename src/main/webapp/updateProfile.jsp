<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Get parameters
    String email = request.getParameter("email");
    String field = request.getParameter("field");
    String value = "";

    // Map field names to correct parameter
    switch(field) {
        case "name": value = request.getParameter("name"); break;
        case "password": value = request.getParameter("password"); break;
        case "address": value = request.getParameter("address"); break;
        case "category": value = request.getParameter("category"); break;
        case "typeuser": value = request.getParameter("typeuser"); break;
        case "interests": value = request.getParameter("interests"); break;
        default: value = ""; break;
    }

    if(email == null || field == null || value == null || value.trim().isEmpty()) {
        session.setAttribute("msg", "Invalid input! Update failed.");
        response.sendRedirect("about.jsp");
        return;
    }

    // Database connection
    Connection conn = null;
    PreparedStatement ps = null;

    String dbURL = "jdbc:oracle:thin:@localhost:1521:xe";
    String dbUser = "HR";
    String dbPass = "hr";

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        // Update query
        String sql = "UPDATE students SET " + field + " = ? WHERE email = ?";
        ps = conn.prepareStatement(sql);
        ps.setString(1, value);
        ps.setString(2, email);

        int updated = ps.executeUpdate();
        if(updated > 0){
            session.setAttribute("msg", field.substring(0,1).toUpperCase() + field.substring(1) + " updated successfully!");
        } else {
            session.setAttribute("msg", "Update failed. Please try again.");
        }

        response.sendRedirect("about.jsp");

    } catch(Exception e){
        e.printStackTrace();
        session.setAttribute("msg", "Database error! Update failed.");
        response.sendRedirect("about.jsp");
    } finally {
        if(ps != null) try { ps.close(); } catch(Exception e) {}
        if(conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>

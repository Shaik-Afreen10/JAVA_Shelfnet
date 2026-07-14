<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String email = request.getParameter("email");
    String pass = request.getParameter("pwd");

    if(email != null) email = email.trim();
    if(pass != null) pass = pass.trim();

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String dbURL = "jdbc:oracle:thin:@localhost:1521:xe";
    String dbUser = "HR";
    String dbPass = "hr";

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        String sql = "SELECT TypeUser FROM students WHERE LOWER(email) = ? AND password = ?";
        ps = conn.prepareStatement(sql);
        ps.setString(1, email.toLowerCase());
        ps.setString(2, pass);

        rs = ps.executeQuery();

        if(rs.next()) {
            String typeUser = rs.getString("TypeUser");
            session.setAttribute("userEmail", email);
            session.setAttribute("typeUser", typeUser);

            if(typeUser.equalsIgnoreCase("Admin")) {
                response.sendRedirect("adminDashboard.jsp");
            } else if(typeUser.equalsIgnoreCase("User")) {
                response.sendRedirect("userDashboard.jsp");
            } else {
                session.setAttribute("err", "Invalid user type!");
                response.sendRedirect("login.jsp");
            }
        } else {
            session.setAttribute("err", "Invalid Email or Password");
            response.sendRedirect("login.jsp");
        }
    } catch(Exception e) {
        e.printStackTrace();
        session.setAttribute("err", "Database Error! Please try again.");
        response.sendRedirect("login.jsp");
    } finally {
        if(rs != null) try { rs.close(); } catch(Exception e) {}
        if(ps != null) try { ps.close(); } catch(Exception e) {}
        if(conn != null) try { conn.close(); } catch(Exception e) {}
    }
%>

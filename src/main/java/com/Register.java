package com;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/register")
public class Register extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String gender = request.getParameter("gender");
        String[] interestsArr = request.getParameterValues("interests");
        String interests = (interestsArr != null) ? String.join(", ", interestsArr) : "";
        String category = request.getParameter("category");
        String address = request.getParameter("address");
        String typeUser = "User"; // 🔒 Always set to User for security

        Connection con = null;
        PreparedStatement ps = null;
        PreparedStatement checkEmail = null;
        ResultSet rs = null;

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "HR", "hr");

            // Check if email already exists
            checkEmail = con.prepareStatement("SELECT email FROM students WHERE email = ?");
            checkEmail.setString(1, email);
            rs = checkEmail.executeQuery();

            if (rs.next()) {
                response.getWriter().println("<script>alert('This email is already registered.');location='register.jsp';</script>");
                return;
            }

            String sql = "INSERT INTO students (name, email, password, gender, interests, category, TypeUser, address) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

         ps = con.prepareStatement(sql);
         ps.setString(1, name);
         ps.setString(2, email);
         ps.setString(3, password);
         ps.setString(4, gender);
         ps.setString(5, interests);
         ps.setString(6, category);
         ps.setString(7, typeUser);
         ps.setString(8, address);

            int i = ps.executeUpdate();

            if (i > 0) {
                HttpSession session = request.getSession();
                session.setAttribute("msg", "Registration successful! Please login.");
                response.sendRedirect("login.jsp");
            } else {
                response.getWriter().println("<script>alert('Error registering user. Please try again.');location='register.jsp';</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<script>alert('Database error: " + e.getMessage() + "');location='register.jsp';</script>");
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (checkEmail != null) checkEmail.close();
                if (con != null) con.close();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }
    }
}

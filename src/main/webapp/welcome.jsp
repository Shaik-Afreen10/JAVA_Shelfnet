<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ include file="header.jsp" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    if(userEmail == null){
        session.setAttribute("msg", "Please login first!");
        response.sendRedirect("login.jsp");
        return;
    }

    // Fetch user's name from database for greeting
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
        String sql = "SELECT name FROM students WHERE email=?";
        ps = conn.prepareStatement(sql);
        ps.setString(1, userEmail);
        rs = ps.executeQuery();
        if(rs.next()){
            userName = rs.getString("name");
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        if(rs != null) try{ rs.close(); } catch(Exception e){}
        if(ps != null) try{ ps.close(); } catch(Exception e){}
        if(conn != null) try{ conn.close(); } catch(Exception e){}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Welcome - ShelfNet</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        body {
            background-color: #f3e5ab;
            font-family: 'Georgia', serif;
            color: #3e2723;
            text-align: center;
            padding-top: 80px;
            margin: 0;
        }

        h1 {
            font-size: 50px;
            background: linear-gradient(to right, #8B4513, #D2B48C);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: 1px 1px 2px #654321;
            margin-bottom: 40px;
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

        .btn:hover {
            background: linear-gradient(135deg, #deb887, #a0522d);
            transform: scale(1.05);
        }

        footer {
            margin-top: 80px;
            color: #5c4033;
            font-size: 14px;
        }
    </style>
</head>
<body>

<h1>Welcome, <%= userName %>!</h1>

<a href="about.jsp"><button class="btn">My Profile</button></a>
<a href="logout.jsp"><button class="btn">Logout</button></a>

<footer>© 2025 ShelfNet Library — Where Stories Live Forever 📚</footer>

</body>
</html>

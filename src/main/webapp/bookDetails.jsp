<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ include file="header.jsp" %>

<%
    // Prevent caching
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires",0);

    // Get existing session
    HttpSession sessionObj = request.getSession(false);
    if(sessionObj == null || sessionObj.getAttribute("userEmail") == null){
%>
        <script>
            window.location.replace("login.jsp");
        </script>
<%
        return;
    }

    // Only allow User type (optional)
    String typeUser = sessionObj.getAttribute("typeUser").toString();
    if(!typeUser.equalsIgnoreCase("User")){
        response.sendRedirect("adminDashboard.jsp");
        return;
    }

    String bookId = request.getParameter("id");
    if(bookId == null){
        response.sendRedirect("userDashboard.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    String dbURL = "jdbc:oracle:thin:@localhost:1521:xe";
    String dbUser = "HR";
    String dbPass = "hr";

    String title="", author="", category="", description="";
    int published_year=0, available_copies=0;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        ps = conn.prepareStatement("SELECT * FROM books WHERE id=?");
        ps.setInt(1, Integer.parseInt(bookId));
        rs = ps.executeQuery();

        if(rs.next()){
            title = rs.getString("title");
            author = rs.getString("author");
            category = rs.getString("category");
            description = rs.getString("description");
            published_year = rs.getInt("published_year");
            available_copies = rs.getInt("available_copies");
        } else {
            response.sendRedirect("userDashboard.jsp");
            return;
        }
    } catch(Exception e){ 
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
    <title>Book Details - <%= title %></title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        body { font-family: Georgia, serif; background-color:#fdf5e6; color:#3e2723; padding:50px; }
        h1 { font-size:36px; }
        p { font-size:18px; margin:8px 0; }
        .btn { padding:10px 20px; margin-top:20px; font-weight:bold; border:none; border-radius:8px; cursor:pointer; background:linear-gradient(135deg,#a0522d,#deb887); color:#fff8dc; transition:0.3s; }
        .btn:hover { background:linear-gradient(135deg,#deb887,#a0522d); }
        .logout { position:fixed; top:20px; right:20px; padding:10px 20px; background:#e74c3c; color:#fff; text-decoration:none; border-radius:8px; font-weight:bold; }
        .logout:hover { background:#c0392b; }
    </style>
</head>
<body>

<a href="logout.jsp" class="logout">Logout</a>

<h1><%= title %></h1>
<p><strong>Author:</strong> <%= author %></p>
<p><strong>Category:</strong> <%= category %></p>
<p><strong>Published Year:</strong> <%= published_year %></p>
<p><strong>Available Copies:</strong> <%= available_copies %></p>
<p><strong>Description:</strong> <%= description %></p>

<a href="userDashboard.jsp"><button class="btn">Back to Dashboard</button></a>
</body>
</html>

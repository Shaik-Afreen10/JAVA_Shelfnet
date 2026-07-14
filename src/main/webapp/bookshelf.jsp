<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    HttpSession sessionObj = request.getSession(false);

    if(sessionObj == null || sessionObj.getAttribute("userEmail") == null){
        // User is not logged in, set the message
        session.setAttribute("msg","Please login first!");
        response.sendRedirect("login.jsp");
        return;
    }

    // User is logged in, redirect based on type
    String typeUser = sessionObj.getAttribute("typeUser").toString();
    if(typeUser.equalsIgnoreCase("Admin")){
        response.sendRedirect("adminDashboard.jsp");
    } else {
        response.sendRedirect("userDashboard.jsp");
    }
%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
    if(session != null){
        session.invalidate();
    }
    // Set a success message in session
    session = request.getSession(); // create a new session to store the message
    session.setAttribute("msg", "You have successfully logged out!");
    // Redirect to index page
    response.sendRedirect("index.jsp");
%>
</body>
</html>
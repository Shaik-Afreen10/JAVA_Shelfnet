<%-- header.jsp --%>
<%
    // Use a different variable name to avoid duplicate sessionObj
    HttpSession headerSession = request.getSession(false);
    boolean loggedIn = false;
    String dashboardLink = "login.jsp";

    if(headerSession != null){
        if(headerSession.getAttribute("userEmail") != null) loggedIn = true;
        Object typeUserObj = headerSession.getAttribute("typeUser");
        if(typeUserObj != null){
            String typeUser = typeUserObj.toString();
            if(typeUser.equalsIgnoreCase("Admin")) dashboardLink = "adminDashboard.jsp";
            else if(typeUser.equalsIgnoreCase("User")) dashboardLink = "userDashboard.jsp";
        }
    }
%>

<style>
.header {
    background: linear-gradient(to right, #a0522d, #deb887);
    padding: 15px 0;
    text-align: center;
    width:100%;
    color: #fff8dc;
    font-family: 'Georgia', serif;
    letter-spacing: 2px;
    font-size: 28px;
    font-weight: bold;
    box-shadow: 0 2px 8px rgba(80, 40, 10, 0.5);
    position: sticky;
    top: 0;
    z-index: 100;
}
.nav-bar { margin-top: 10px; }
.nav-bar a {
    color: #fff8dc;
    text-decoration: none;
    margin: 0 15px;
    font-size: 16px;
    transition: 0.3s;
}
.nav-bar a:hover { color: #3e2723; text-decoration: underline; }
</style>

<div class="header">
    &#x1F4DA; ShelfNet Library Portal
    <div class="nav-bar">
        <a href="index.jsp">Home</a>
        <% if(!loggedIn){ %>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
        <% } %>
        <a href="about.jsp">About</a>
       <a href="bookshelf.jsp">BookShelf</a>
       
        <% if(loggedIn){ %>
            <a href="logout.jsp">Logout</a>
        <% } %>
    </div>
</div>

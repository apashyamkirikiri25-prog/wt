<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Home - EventPro</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>Welcome to EventPro</h1>
        <p>Your one-stop destination for discovering and booking amazing events.</p>
        
        <div class="card">
            <h2>Featured Events</h2>
            <p>Explore our catalog to find tech conferences, music festivals, and more!</p>
            <a href="EventServlet?action=list" class="btn">View Catalog</a>
        </div>
        
        <% if(session.getAttribute("user") != null) { %>
            <div class="card">
                <h3>Welcome back, <%= ((com.event.model.User)session.getAttribute("user")).getName() %>!</h3>
                <a href="LogoutServlet" class="btn btn-danger">Logout</a>
            </div>
        <% } else { %>
            <div class="card">
                <h3>Join us today!</h3>
                <a href="register.jsp" class="btn">Register</a>
                <a href="login.jsp" class="btn">Login</a>
            </div>
        <% } %>
    </div>
</body>
</html>

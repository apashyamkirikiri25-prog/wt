<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Event Catalog</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/script.js"></script>
</head>
<body>
    <div class="container">
        <h1>Event Catalog</h1>
        <div class="grid">
            <c:forEach var="event" items="${events}">
                <div class="card">
                    <h3>${event.title}</h3>
                    <p><strong>Date:</strong> ${event.eventDate}</p>
                    <p><strong>Location:</strong> ${event.location}</p>
                    <p><strong>Price:</strong> $${event.price}</p>
                    <p>${event.description}</p>
                    <button class="btn" onclick="addToCart(${event.id}, '${event.title}', ${event.price})">Add to Cart</button>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>

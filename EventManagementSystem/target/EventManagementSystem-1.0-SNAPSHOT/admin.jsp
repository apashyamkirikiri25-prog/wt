<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>Admin Dashboard</h1>
        <div class="card">
            <h2>Add New Event</h2>
            <form action="EventServlet" method="POST">
                <input type="hidden" name="action" value="add">
                <div class="form-group"><label>Title</label><input type="text" name="title" required></div>
                <div class="form-group"><label>Description</label><input type="text" name="description" required></div>
                <div class="form-group"><label>Date (YYYY-MM-DD)</label><input type="date" name="date" required></div>
                <div class="form-group"><label>Location</label><input type="text" name="location" required></div>
                <div class="form-group"><label>Price</label><input type="number" step="0.01" name="price" required></div>
                <div class="form-group"><label>Available Seats</label><input type="number" name="seats" required></div>
                <button type="submit" class="btn">Add Event</button>
            </form>
        </div>
    </div>
</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/validation.js"></script>
</head>
<body>
    <div class="container" style="max-width: 400px;">
        <div class="card">
            <h2>Register</h2>
            <form action="RegisterServlet" method="POST" onsubmit="return validateRegistration()">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" id="name" name="name">
                </div>
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" id="email" name="email">
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" id="password" name="password">
                </div>
                <div class="form-group">
                    <label>Confirm Password</label>
                    <input type="password" id="confirmPassword">
                </div>
                <button type="submit" class="btn">Register</button>
            </form>
        </div>
    </div>
</body>
</html>

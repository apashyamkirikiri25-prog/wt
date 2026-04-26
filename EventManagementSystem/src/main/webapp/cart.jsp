<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/script.js"></script>
</head>
<body>
    <div class="container">
        <h1>Your Booking Cart</h1>
        <div class="card">
            <table id="cartTable">
                <thead>
                    <tr>
                        <th>Event</th>
                        <th>Price</th>
                        <th>Tickets</th>
                        <th>Total</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="cartTableBody">
                    <!-- Loaded via JS -->
                </tbody>
            </table>
            <h3 style="text-align: right; margin-top: 1rem;">Total: <span id="cartTotal">$0.00</span></h3>
            <div style="text-align: right; margin-top: 1rem;">
                <a href="checkout.jsp" class="btn">Proceed to Checkout</a>
            </div>
        </div>
    </div>
</body>
</html>

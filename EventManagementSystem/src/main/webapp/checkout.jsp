<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        function prepareCheckout() {
            let cart = localStorage.getItem('eventCart');
            document.getElementById('cartData').value = cart;
        }
    </script>
</head>
<body>
    <div class="container" style="max-width: 600px;">
        <div class="card">
            <h2>Checkout & Payment Simulation</h2>
            <form action="CheckoutServlet" method="POST" onsubmit="prepareCheckout()">
                <input type="hidden" id="cartData" name="cartData">
                <div class="form-group">
                    <label>Cardholder Name</label>
                    <input type="text" required>
                </div>
                <div class="form-group">
                    <label>Card Number</label>
                    <input type="text" placeholder="XXXX-XXXX-XXXX-XXXX" required>
                </div>
                <div style="display: flex; gap: 1rem;">
                    <div class="form-group" style="flex: 1;">
                        <label>Expiry Date</label>
                        <input type="text" placeholder="MM/YY" required>
                    </div>
                    <div class="form-group" style="flex: 1;">
                        <label>CVV</label>
                        <input type="text" required>
                    </div>
                </div>
                <button type="submit" class="btn" onclick="localStorage.removeItem('eventCart')">Pay & Book</button>
            </form>
        </div>
    </div>
</body>
</html>

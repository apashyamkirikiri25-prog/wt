// Week 4: JavaScript shopping/cart-style functionality
// Week 12: Fetch API integration

document.addEventListener("DOMContentLoaded", () => {
    loadCart();
});

function addToCart(eventId, title, price) {
    let cart = JSON.parse(localStorage.getItem('eventCart')) || [];
    let existingItem = cart.find(item => item.eventId === eventId);
    
    if(existingItem) {
        existingItem.quantity += 1;
    } else {
        cart.push({eventId: eventId, title: title, price: parseFloat(price), quantity: 1});
    }
    
    localStorage.setItem('eventCart', JSON.stringify(cart));
    alert('Event added to cart!');
    
    // AJAX to sync with server (Week 12)
    syncCartWithServer(eventId, 1);
}

function syncCartWithServer(eventId, quantity) {
    fetch('CartServlet', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: `action=add&eventId=${eventId}&quantity=${quantity}`
    }).then(response => response.json())
      .then(data => console.log("Server cart updated: ", data))
      .catch(error => console.error("Error syncing cart: ", error));
}

function loadCart() {
    let cartTableBody = document.getElementById('cartTableBody');
    let cartTotal = document.getElementById('cartTotal');
    
    if(!cartTableBody) return;
    
    let cart = JSON.parse(localStorage.getItem('eventCart')) || [];
    cartTableBody.innerHTML = '';
    let total = 0;
    
    cart.forEach((item, index) => {
        let itemTotal = item.price * item.quantity;
        total += itemTotal;
        cartTableBody.innerHTML += `
            <tr>
                <td>${item.title}</td>
                <td>$${item.price.toFixed(2)}</td>
                <td>
                    <input type="number" value="${item.quantity}" min="1" onchange="updateCart(${index}, this.value)">
                </td>
                <td>$${itemTotal.toFixed(2)}</td>
                <td><button class="btn btn-danger" onclick="removeFromCart(${index})">Remove</button></td>
            </tr>
        `;
    });
    
    cartTotal.innerText = `$${total.toFixed(2)}`;
}

function updateCart(index, quantity) {
    let cart = JSON.parse(localStorage.getItem('eventCart'));
    cart[index].quantity = parseInt(quantity);
    localStorage.setItem('eventCart', JSON.stringify(cart));
    loadCart();
}

function removeFromCart(index) {
    let cart = JSON.parse(localStorage.getItem('eventCart'));
    cart.splice(index, 1);
    localStorage.setItem('eventCart', JSON.stringify(cart));
    loadCart();
}

function clearCart() {
    localStorage.removeItem('eventCart');
}

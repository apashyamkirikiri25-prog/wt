// Week 3: JavaScript form validation

function validateRegistration() {
    let name = document.getElementById('name').value;
    let email = document.getElementById('email').value;
    let password = document.getElementById('password').value;
    let confirm = document.getElementById('confirmPassword').value;
    
    if(name.length < 3) {
        alert("Name must be at least 3 characters long.");
        return false;
    }
    
    let emailPattern = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
    if(!emailPattern.test(email)) {
        alert("Please enter a valid email address.");
        return false;
    }
    
    if(password.length < 6) {
        alert("Password must be at least 6 characters.");
        return false;
    }
    
    if(password !== confirm) {
        alert("Passwords do not match.");
        return false;
    }
    
    return true;
}

function validateLogin() {
    let email = document.getElementById('email').value;
    let password = document.getElementById('password').value;
    if(email === "" || password === "") {
        alert("Email and Password are required.");
        return false;
    }
    return true;
}

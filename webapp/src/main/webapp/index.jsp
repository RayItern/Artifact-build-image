
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String customer = (String) session.getAttribute("customer");
%>
<!DOCTYPE html>
<html>
<head>
<title>FreshFarm | Chicken & Turkey Market</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<style>
* {
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}
body {
    background:#fffaf2;
    color:#333;
}
header {
    background:#176b3a;
    color:white;
    padding:20px 6%;
    display:flex;
    justify-content:space-between;
    align-items:center;
    flex-wrap:wrap;
}
.logo {font-size:27px;font-weight:bold;}
nav a {
    color:white;
    text-decoration:none;
    margin:10px;
    font-weight:bold;
}
.hero {
    min-height:420px;
    background:linear-gradient(90deg,rgba(0,0,0,.75),rgba(0,0,0,.1)),
    url('https://images.unsplash.com/photo-1604503468506-a8da13d82791?w=1600')
    center/cover;
    display:flex;
    align-items:center;
    padding:50px 8%;
    color:white;
}
.hero h1 {font-size:48px;margin-bottom:20px;}
.hero p {font-size:19px;margin-bottom:25px;}
.btn {
    background:#ff9f1c;
    color:#222;
    border:none;
    padding:13px 25px;
    border-radius:7px;
    cursor:pointer;
    font-weight:bold;
}
.section {padding:55px 7%;text-align:center;}
.section h2 {font-size:32px;color:#176b3a;margin-bottom:12px;}
.products {
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(230px,1fr));
    gap:25px;
    margin-top:30px;
}
.product {
    background:white;
    border-radius:13px;
    overflow:hidden;
    box-shadow:0 4px 15px #0002;
    padding-bottom:20px;
}
.product img {
    width:100%;
    height:200px;
    object-fit:cover;
}
.product h3 {margin:15px;}
.product p {color:#176b3a;font-weight:bold;margin:10px;}
.product button {margin-top:10px;}
.cart {
    background:#e8f5e9;
    padding:30px;
    border-radius:12px;
    margin-top:30px;
}
input,select {
    width:100%;
    padding:12px;
    margin:9px 0;
    border:1px solid #ccc;
    border-radius:6px;
}
.modal {
    display:none;
    position:fixed;
    z-index:10;
    inset:0;
    background:#0009;
    justify-content:center;
    align-items:center;
    padding:15px;
}
.modal-content {
    background:white;
    padding:30px;
    border-radius:12px;
    width:100%;
    max-width:420px;
    max-height:90vh;
    overflow:auto;
}
.close {
    float:right;
    cursor:pointer;
    color:red;
    font-size:24px;
}
footer {
    background:#124d2c;
    color:white;
    padding:35px;
    text-align:center;
}
</style>
</head>

<body>

<header>
    <div class="logo">🐔 FreshFarm Poultry</div>
    <nav>
        <a href="#home">Home</a>
        <a href="#products">Products</a>
        <a href="#cart">My Cart</a>
        <a href="javascript:void(0)" onclick="openModal('login')">
        <%= customer == null ? "Login" : "Welcome, " + customer %></a>
    </nav>
</header>

<section class="hero" id="home">
    <div>
        <h1>Fresh Chicken & Turkey<br>Delivered to Your Door!</h1>
        <p>Quality poultry, affordable prices, fresh and healthy products.</p>
        <a href="#products"><button class="btn">Shop Now</button></a>
    </div>
</section>

<section class="section" id="products">
    <h2>Our Poultry Products</h2>
    <p>Choose from our premium selection of chicken and turkey.</p>

    <div class="products">

        <div class="product">
            <img src="https://images.unsplash.com/photo-1587593810167-a84920ea0781?w=600">
            <h3>Fresh Whole Chicken</h3>
            <p>₦12,000 / bird</p>
            <button class="btn" onclick="addCart('Whole Chicken',12000)">Add to Cart</button>
        </div>

        <div class="product">
            <img src="https://images.unsplash.com/photo-1604503468506-a8da13d82791?w=600">
            <h3>Fresh Chicken Wings</h3>
            <p>₦8,000 / pack</p>
            <button class="btn" onclick="addCart('Chicken Wings',8000)">Add to Cart</button>
        </div>

        <div class="product">
            <img src="https://images.unsplash.com/photo-1587593810167-a84920ea0781?w=600">
            <h3>Premium Turkey</h3>
            <p>₦25,000 / portion</p>
            <button class="btn" onclick="addCart('Premium Turkey',25000)">Add to Cart</button>
        </div>

        <div class="product">
            <img src="https://images.unsplash.com/photo-1607623814075-e51df1bdc82f?w=600">
            <h3>Turkey Wings</h3>
            <p>₦15,000 / pack</p>
            <button class="btn" onclick="addCart('Turkey Wings',15000)">Add to Cart</button>
        </div>

        <div class="product">
            <img src="https://images.unsplash.com/photo-1604503468506-a8da13d82791?w=600">
            <h3>Chicken Drumsticks</h3>
            <p>₦9,000 / pack</p>
            <button class="btn" onclick="addCart('Chicken Drumsticks',9000)">Add to Cart</button>
        </div>

        <div class="product">
            <img src="https://images.unsplash.com/photo-1587593810167-a84920ea0781?w=600">
            <h3>Smoked Turkey</h3>
            <p>₦30,000 / pack</p>
            <button class="btn" onclick="addCart('Smoked Turkey',30000)">Add to Cart</button>
        </div>

    </div>
</section>

<section class="section" id="cart">
    <h2>🛒 Your Shopping Cart</h2>
    <div class="cart">
        <div id="cartItems">Your cart is empty.</div>
        <h3 id="total">Total: ₦0</h3>
        <br>
        <button class="btn" onclick="checkout()">Proceed to Checkout</button>
    </div>
</section>

<!-- LOGIN MODAL -->
<div class="modal" id="login">
    <div class="modal-content">
        <span class="close" onclick="closeModal('login')">×</span>
        <h2>Customer Login</h2>
        <form method="post" action="login.jsp">
            <input name="email" type="email" placeholder="Email Address" required>
            <input name="password" type="password" placeholder="Password" required>
            <button class="btn" type="submit">Login</button>
        </form>
        <p>New customer?
        <a href="javascript:void(0)" onclick="switchModal()">Register here</a></p>
    </div>
</div>

<!-- REGISTRATION MODAL -->
<div class="modal" id="register">
    <div class="modal-content">
        <span class="close" onclick="closeModal('register')">×</span>
        <h2>Create Account</h2>
        <form method="post" action="register.jsp">
            <input name="fullname" placeholder="Full Name" required>
            <input name="email" type="email" placeholder="Email Address" required>
            <input name="phone" placeholder="Phone Number" required>
            <input name="password" type="password" placeholder="Create Password" required>
            <button class="btn" type="submit">Register</button>
        </form>
    </div>
</div>

<!-- CHECKOUT MODAL -->
<div class="modal" id="payment">
    <div class="modal-content">
        <span class="close" onclick="closeModal('payment')">×</span>
        <h2>Checkout & Payment</h2>
        <form method="post" action="checkout.jsp" onsubmit="return prepareCheckout()">
            <input name="fullname" placeholder="Customer Full Name" required>
            <input name="email" type="email" placeholder="Email Address" required>
            <input name="phone" placeholder="Phone Number" required>
            <input name="address" placeholder="Delivery Address" required>
            <select name="paymentMethod" required>
                <option value="">Select Payment Method</option>
                <option value="Paystack">Paystack - Card/Bank/USSD</option>
                <option value="Bank Transfer">Bank Transfer</option>
                <option value="Cash on Delivery">Cash on Delivery</option>
            </select>
            <input type="hidden" name="cartData" id="cartData">
            <input type="hidden" name="total" id="checkoutTotal">
            <button class="btn" type="submit">Continue to Payment</button>
        </form>
    </div>
</div>

<footer>
    <h2>🐔 FreshFarm Poultry Market</h2>
    <p>Freshness You Can Trust!</p>
    <p>Chicken | Turkey | Quality | Affordable Prices</p>
    <p>Contact: +234 800 000 0000</p>
    <p>© 2026 FreshFarm Poultry. All Rights Reserved.</p>
</footer>

<script>
let cart = [];

function addCart(name,price) {
    let item = cart.find(p => p.name === name);
    if(item) item.qty++;
    else cart.push({name:name,price:price,qty:1});
    displayCart();
}

function displayCart() {
    let html = "";
    let total = 0;

    cart.forEach((item,index) => {
        let subtotal = item.price * item.qty;
        total += subtotal;
        html += `<p>
        ${item.name} - ₦${item.price.toLocaleString()}
        <button onclick="changeQty(${index},-1)">-</button>
        ${item.qty}
        <button onclick="changeQty(${index},1)">+</button>
        = ₦${subtotal.toLocaleString()}
        </p>`;
    });

    document.getElementById("cartItems").innerHTML =
        html || "Your cart is empty.";

    document.getElementById("total").innerHTML =
        "Total: ₦" + total.toLocaleString();
}

function changeQty(index,amount) {
    cart[index].qty += amount;
    if(cart[index].qty <= 0) cart.splice(index,1);
    displayCart();
}

function openModal(id) {
    document.getElementById(id).style.display = "flex";
}

function closeModal(id) {
    document.getElementById(id).style.display = "none";
}

function switchModal() {
    closeModal('login');
    openModal('register');
}

function checkout() {
    if(cart.length === 0) {
        alert("Please add products to your cart first.");
        return;
    }
    openModal('payment');
}

function prepareCheckout() {
    document.getElementById("cartData").value = JSON.stringify(cart);
    let total = cart.reduce((sum,p) => sum + p.price*p.qty,0);
    document.getElementById("checkoutTotal").value = total;
    return true;
}
</script>

</body>
</html>


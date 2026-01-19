<%@ page import="java.util.*, com.app.model.Cart, com.app.model.CartItem" %>
<%
    Cart cart = (Cart) session.getAttribute("cart");
    Integer restaurantId = (Integer) session.getAttribute("oldRestaurantId");
%>

<!DOCTYPE html>
<html>
<head>
<title> Cart</title>

<!-- Font Awesome for cart icon -->
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
*{
    font-family: Arial, Helvetica, sans-serif;
    box-sizing: border-box;
}

body{
    margin:0;
    background:#ffffff;
}

.cart-container{
    width:900px;
    margin:40px auto;
}

.cart-title{
    font-size:28px;
    font-weight:bold;
    color:#ff6600;
    margin-bottom:20px;
}

.cart-item{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:20px;
    margin-bottom:15px;
    border-radius:10px;
    box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

.item-info h3{
    margin:0;
    color:#333;
}

.item-info p{
    margin:5px 0;
    color:#555;
}

.quantity-controls{
    display:flex;
    align-items:center;
    gap:10px;
}

.quantity-btn{
    background:#ff6600;
    color:#fff;
    border:none;
    width:35px;
    height:35px;
    font-size:18px;
    font-weight:bold;
    border-radius:6px;
    cursor:pointer;
}

.quantity-btn:disabled{
    background:#ccc;
}

.qty{
    min-width:20px;
    text-align:center;
    font-weight:bold;
}

.remove-btn{
    background:#ff3333;
    color:#fff;
    border:none;
    padding:6px 14px;
    border-radius:6px;
    cursor:pointer;
}

.cart-summary{
    margin-top:30px;
    padding:20px;
    border-radius:10px;
    box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

.grand-total{
    font-size:22px;
    font-weight:bold;
    color:#ff6600;
    margin-bottom:15px;
}

.action-buttons{
    display:flex;
    gap:15px;
}

.add-more-btn{
    border:2px solid #ff6600;
    color:#ff6600;
    padding:10px 20px;
    border-radius:8px;
    background:#fff;
    font-weight:bold;
    cursor:pointer;
}

.checkout-btn{
    background:#ff6600;
    color:#fff;
    border:none;
    padding:12px 30px;
    font-size:16px;
    font-weight:bold;
    border-radius:8px;
}

/* EMPTY CART STYLES */
.empty-cart{
    height:70vh;
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    text-align:center;
}

.empty-cart i{
    font-size:80px;
    color:#ff6600;
    margin-bottom:15px;
}

.empty-cart h2{
    font-size:30px;
    color:#333;
}

.empty-cart p{
    font-size:18px;
    color:#666;
}
</style>
</head>

<body>

<div class="cart-container">


<%
if(cart != null && !cart.getItems().isEmpty()){
    for(CartItem item : cart.getItems().values()){
%>

<div class="cart-item">

    <div class="item-info">
        <h3><%= item.getName() %></h3>
        <p>Price: Rs. <%= item.getPrice() %></p>
        <p>Total: Rs. <%= item.getPrice() * item.getQuantity() %></p>
    </div>

    <div class="quantity-controls">

        <!-- PLUS -->
        <form action="cart" method="get">
            <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
            <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
            <button class="quantity-btn">+</button>
        </form>

        <div class="qty"><%= item.getQuantity() %></div>

        <!-- MINUS -->
        <form action="cart" method="get">
            <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
            <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
            <button class="quantity-btn" <%= item.getQuantity()==1?"disabled":"" %>>-</button>
        </form>

        <!-- REMOVE -->
        <form action="cart" method="get">
            <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
            <input type="hidden" name="action" value="remove">
            <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
            <button class="remove-btn">Remove</button>
        </form>

    </div>
</div>

<%
    }
%>

<div class="cart-summary">
    <div class="grand-total">
        Grand Total: Rs. <%= cart.getTotalPrice() %>
    </div>

    <div class="action-buttons">

        <form action="cart" method="get">
            <input type="hidden" name="action" value="addMore">
            <button type="submit" class="add-more-btn">
                Add More Items
            </button>
        </form>

        <form action="checkout.jsp" method="post">
            <button class="checkout-btn">Proceed to Checkout</button>
        </form>
    </div>
</div>

<%
}else{
%>

<div class="empty-cart">
    <i class="fa-solid fa-cart-shopping"></i>
    <h2>Your Cart</h2>
    <p>Your cart is empty.</p>
</div>

<%
}
%>

</div>
</body>
</html>

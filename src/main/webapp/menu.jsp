<%@ page import="java.util.*,com.app.model.Menu" %>
<!DOCTYPE html>
<html>
<head>
<title>Restaurant Menu</title>

<style>
*{
    box-sizing:border-box;
    font-family: Arial, Helvetica, sans-serif;
}
body{
    margin:0;
    background:#fff;
}

/* NAVBAR */
.navbar{
    position:fixed;
    top:0;
    left:0;
    right:0;
    height:75px;
    background:#ff6a00;
    color:#fff;
    display:flex;
    align-items:center;
    justify-content:space-between;
    padding:0 40px;
    z-index:1000;
}
.navbar h2{ margin:0; }

/* NAV LINKS */
.nav-links{
    display:flex;
    align-items:center;
}
.nav-links a{
    color:#fff;
    text-decoration:none;
    font-weight:bold;
    margin-left:25px;
    position:relative;
}

/* CART COUNT BADGE */
.cart-count{
    position:absolute;
    top:-8px;
    right:-12px;
    background:#000;
    color:#fff;
    font-size:13px;
    font-weight:bold;
    padding:2px 7px;
    border-radius:50%;
}

/* SEARCH */
.search{
    margin-top:95px;
    text-align:center;
    padding:25px;
}
.search input{
    width:60%;
    padding:16px 20px;
    font-size:17px;
    border-radius:30px;
    border:2px solid #ff6a00;
    outline:none;
}

/* MENU GRID */
.menu{
    padding:40px 70px;
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:45px;
}

/* CARD */
.card{
    background:#fff;
    border-radius:22px;
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
    overflow:hidden;
}

/* IMAGE SPACE */
.card img{
    width:100%;
    height:260px;
    object-fit:cover;
    background:#f5f5f5;
}

/* CONTENT */
.content{
    padding:26px;
}
.name{
    font-size:26px;
    font-weight:bold;
    color:#222;
}
.desc{
    font-size:16px;
    color:#555;
    margin:10px 0 18px;
    line-height:1.5;
}

/* PRICE */
.price{
    font-size:24px;
    font-weight:bold;
    color:#ff6a00;
    margin-bottom:18px;
}

/* BUTTON */
.btn{
    display:inline-block;
    padding:14px 36px;
    background:#ff6a00;
    color:#fff;
    text-decoration:none;
    border-radius:30px;
    font-weight:bold;
    font-size:16px;
}

/* RESPONSIVE */
@media(max-width:1100px){
    .menu{ grid-template-columns:repeat(2,1fr); }
}
@media(max-width:700px){
    .menu{ grid-template-columns:1fr; }
}
</style>
</head>

<body>

<%
/* CART COUNT (SAFE – NO BREAK) */
int cartCount = 0;
Object cartObj = session.getAttribute("cart");
if(cartObj != null){
    try{
        cartCount = ((com.app.model.Cart)cartObj).getTotalQuantity();
    }catch(Exception e){}
}
%>

<!-- NAVBAR -->
<div class="navbar">
    <h2>FoodieHub</h2>
    <div class="nav-links">
        <a href="home.html">Home</a>
        <a href="menu">Menu</a>
        <a href="cart.jsp">
            Cart
            <% if(cartCount > 0){ %>
                <span class="cart-count"><%=cartCount%></span>
            <% } %>
        </a>
        <a href="login.html">Logout</a>
    </div>
</div>

<!-- SEARCH -->
<div class="search">
    <input type="text" placeholder="Search for food...">
</div>

<!-- MENU -->
<div class="menu">

<%
Object obj = request.getAttribute("allMenusByRestaurant");

if(obj != null){
    List<Menu> menus = (List<Menu>) obj;
    for(Menu m : menus){
%>

<div class="card">
    <img src="<%=m.getImagePath()%>" alt="Food Image">
    <div class="content">
        <div class="name"><%=m.getItemName()%></div>
        <div class="desc"><%=m.getDescription()%></div>
        <div class="price">&#8377; <%=m.getPrice()%></div>
        <a href="cart?action=add&itemId=<%=m.getMenuId()%>&quantity=1&restaurantId=<%=m.getRestaurantId()%>"
           class="btn">Add to Cart</a>
    </div>
</div>

<%
    }
}else{
%>
<h2 style="color:red;">No menu items available</h2>
<%
}
%>

</div>

</body>
</html>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.util.List, com.app.model.Restaurant" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FoodieHub | Restaurants</title>

<!-- ✅ Font Awesome Icons -->
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
body{
    margin:0;
    font-family: Arial, Helvetica, sans-serif;
    background:#fffaf3;
    color:#333;
}

/* ===== NAVBAR ===== */
.navbar{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:16px 40px;
    background:#ff8c00;
    color:white;
}

/* ⭐ LOGO + TAGLINE */
.logo{
    display:flex;
    flex-direction:column;
    line-height:1.1;
}

.logo h1{
    margin:0;
    font-size:26px;
    font-weight:bold;
}

.logo span{
    font-size:13px;
    opacity:0.9;
}

/* ===== NAV LINKS ===== */
.nav-links a{
    margin-left:25px;
    text-decoration:none;
    color:white;
    font-weight:600;
}

.nav-links a i{
    margin-right:6px;
    font-size:14px;
}

/* ===== SEARCH SECTION ===== */
.search-section{
    display:flex;
    justify-content:center;
    align-items:center;
    gap:12px;
    padding:25px;
    background:#fff3e0;
}

.search-section input{
    width:420px;
    padding:12px 16px;
    font-size:16px;
    border-radius:30px;
    border:1px solid #ff8c00;
}

.order-btn{
    padding:12px 22px;
    border:none;
    border-radius:30px;
    background:#ff8c00;
    color:white;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
}

/* ===== RESTAURANT GRID ===== */
.restaurant-grid{
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:35px;
    padding:40px;
}

.card{
    background:white;
    border-radius:18px;
    padding:18px;
    min-height:420px;
    box-shadow:0 10px 30px rgba(0,0,0,0.15);
    transition:transform 0.25s ease;
    display:flex;
    flex-direction:column;
    justify-content:space-between;
}

.card:hover{
    transform:translateY(-8px);
}

.media img{
    width:100%;
    height:200px;
    object-fit:cover;
    border-radius:14px;
}

.card-header{
    display:flex;
    justify-content:space-between;
    margin-top:10px;
}

.tag{
    font-size:13px;
    padding:6px 12px;
    border-radius:20px;
    font-weight:bold;
}

.green{
    background:#4caf50;
    color:white;
}

.saffron{
    background:#ff8c00;
    color:white;
}

.name{
    font-size:22px;
    margin:12px 0 6px;
}

.meta{
    display:flex;
    justify-content:space-between;
    margin-top:12px;
    align-items:center;
}

.view-menu-btn{
    margin-top:16px;
    padding:10px 16px;
    background:#ff8c00;
    color:white;
    text-align:center;
    border-radius:10px;
    font-weight:bold;
    font-size:14px;
    cursor:pointer;
}

.view-menu-btn:hover{
    background:#e57c00;
}

.rating{
    background:#4caf50;
    color:white;
    padding:6px 10px;
    border-radius:10px;
}

.free{
    color:#4caf50;
    font-weight:bold;
    font-size:14px;
}

/* ===== HERO SECTION ===== */
.welcome-section{
    position:relative;
    height:420px;
    background:url("images/home.jpg");
    background-size:cover;
    background-position:center;
    display:flex;
    align-items:center;
    padding:0 60px;
    color:white;
}

@media(max-width:1000px){
    .restaurant-grid{ grid-template-columns:repeat(2,1fr); }
}
@media(max-width:650px){
    .restaurant-grid{ grid-template-columns:1fr; }
}
</style>
</head>

<body>

<!-- ===== NAVBAR ===== -->
<div class="navbar">
    <div class="logo">
        <h1>FoodieHub</h1>
        <span>Good Food. One Hub.</span>
    </div>

    <div class="nav-links">
        <a href="home.jsp">
            <i class="fa-solid fa-house"></i> Home
        </a>
        <a href="login.jsp">
            <i class="fa-solid fa-right-to-bracket"></i> Login
        </a>
        <a href="register.jsp">
            <i class="fa-solid fa-user-plus"></i> Register
        </a>
        <a href="cart.jsp">
            <i class="fa-solid fa-cart-shopping"></i> Cart
        </a>
    </div>
</div>

<div class="search-section">
    <input type="text" placeholder="Search biryani, sushi, indiranagar">
    <button class="order-btn">Order Now</button>
</div>

<%
List<Restaurant> allRestaurants =
    (List<Restaurant>) request.getAttribute("allRestaurants");
%>

<!-- ===== Welcome Section ===== -->
<div class="welcome-section">
    <div class="welcome-content">
        <h1>Enjoy Your Delicious Meals</h1>
        <p>
            Discover the best restaurants near you and<br>
            order your favorite food with fast delivery and great taste.
        </p>
    </div>
</div>

<div class="restaurant-grid">

<% if(allRestaurants != null && !allRestaurants.isEmpty()){
   for(Restaurant restaurant : allRestaurants){ %>

    <div class="card">
        <div class="media">
            <img src="<%= restaurant.getImagePath() %>"
                 alt="<%= restaurant.getName() %>">
        </div>

        <div class="card-header">
            <span class="tag green">
                ETA <%= restaurant.getDeliveryTime() %> mins
            </span>
            <span class="tag saffron">Indiranagar</span>
        </div>

        <h3 class="name"><%= restaurant.getName() %></h3>

        <div class="meta">
            <span><%= restaurant.getCuisineType() %></span>
            <span class="free">Free delivery</span>
            <span class="rating">★ <%= restaurant.getRating() %></span>
        </div>

        <a href="menu?restaurantId=<%= restaurant.getRestaurantId() %>"
           class="view-menu-btn">
            View Menu
        </a>
    </div>

<% }} else { %>
    <h2 style="text-align:center;width:100%;">No restaurants found</h2>
<% } %>

</div>

</body>
</html>

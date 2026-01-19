<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Register</title>

<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    height: 100vh;
    background: linear-gradient(135deg, #ff512f, #dd2476);
    display: flex;
    justify-content: center;
    align-items: center;
}

.card {
    background: #fff;
    padding: 30px;
    width: 320px;
    border-radius: 12px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.2);
    text-align: center;
}

.card h2 {
    margin-bottom: 20px;
}

input {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
}

button {
    width: 100%;
    padding: 10px;
    background: #ff8c00;
    color: #fff;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #e67600;
}

a {
    text-decoration: none;
    color: #ff8c00;
    font-size: 14px;
}
</style>
</head>

<body>
<div class="card">
    <h2>Create Account</h2>

   <form action="RegisterServlet" method="post">

    <input type="text" name="username" placeholder="Full Name" required>

    <input type="email" name="email" placeholder="Email" required>

    <input type="tel" name="phoneNumber" placeholder="Phone Number" required>

    <input type="password" name="password" placeholder="Password" required>

    <button type="submit">Register</button>

</form>
   

    <br>
    <a href="login.jsp">Already have an account? Login</a>
</div>
</body>
</html>

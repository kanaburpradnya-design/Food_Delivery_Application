<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<style>
* {
    box-sizing: border-box;
    font-family: Arial, Helvetica, sans-serif;
}

body {
    margin: 0;
    height: 100vh;
    background: linear-gradient(135deg, #ff512f, #dd2476);
    display: flex;
    justify-content: center;
    align-items: center;
}

.card {
    background: #ffffff;
    width: 360px;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.25);
    text-align: center;
}

.card h2 {
    margin-bottom: 25px;
    color: #333;
}

.card input {
    width: 100%;
    padding: 12px;
    margin-bottom: 15px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 14px;
}

.card input:focus {
    outline: none;
    border-color: #ff8c00;
}

.card button {
    width: 100%;
    padding: 12px;
    background: #ff8c00;
    border: none;
    border-radius: 6px;
    color: white;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

.card button:hover {
    background: #e67600;
}

.card a {
    display: block;
    margin-top: 15px;
    text-decoration: none;
    color: #ff8c00;
    font-size: 14px;
}

.card a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<div class="card">
    <h2>Login</h2>

    <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>

    <a href="register.jsp">New user? Create account</a>
</div>

</body>
</html>

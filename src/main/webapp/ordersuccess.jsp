<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

<!-- ✅ Font Awesome for right mark icon -->
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
    body {
        margin: 0;
        padding: 0;
        height: 100vh;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;

        background:
         linear-gradient(
            rgba(60, 110, 90, 0.65),
            rgba(60, 110, 90, 0.65)
            ),
            url("images/bg.jpg");

        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;

        display: flex;
        justify-content: center;
        align-items: center;
    }

    .success-card {
        width: 400px;
        padding: 36px 32px;
        border-radius: 20px;

        background: white;
        backdrop-filter: blur(6px);
        -webkit-backdrop-filter: blur(6px);

        box-shadow: 0 20px 55px rgba(0, 0, 0, 0.35);
        text-align: center;
        animation: fadeIn 0.6s ease-in-out;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(18px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* ✅ Right mark icon */
    .success-icon {
        font-size: 52px;
        color: #2ecc71;
        margin-bottom: 12px;
    }

    h1 {
        font-size: 22px;
        margin: 10px 0;
        color: #1f3d2b;
        font-weight: 600;
    }

    .order-id {
        font-size: 14px;
        color: #345f4a;
        margin-bottom: 18px;
    }

    .message {
        font-size: 15px;
        color: #264b38;
        line-height: 1.5;
        margin-bottom: 18px;
    }

    .delivery-time {
        font-size: 14px;
        color: #2e5c46;
        margin-bottom: 24px;
    }

    .home-btn {
        display: inline-block;
        padding: 12px 32px;
        background: linear-gradient(135deg, #4fa777, #3d8f64);
        color: #ffffff;
        text-decoration: none;
        border-radius: 14px;
        font-size: 15px;
        font-weight: 600;
        box-shadow: 0 10px 28px rgba(61, 143, 100, 0.6);
        transition: 0.3s ease;
        border: none;
        cursor: pointer;
    }

    .home-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 14px 35px rgba(61, 143, 100, 0.8);
    }
</style>
</head>

<body>

<div class="success-card">

    <!-- ✅ Right mark instead of emoji -->
    <i class="fa-solid fa-circle-check success-icon"></i>

    <h1>Order Placed Successfully!</h1>

    <div class="order-id">
        Order ID:
        <b>
            <%= request.getAttribute("orderId") != null
                ? request.getAttribute("orderId")
                : "FD" + System.currentTimeMillis() %>
        </b>
    </div>

    <div class="message">
        Your food is on the way 🚚<br>
        
    </div>

    <div class="delivery-time">
        ⏱ Estimated delivery in <b id="timer">30:00</b>
    </div>

    <button class="home-btn" onclick="goHome()">Back to Home 🏠</button>
</div>

<script>
    function goHome() {
        window.location.href = "<%= request.getContextPath() %>/restaurants";
    }

    let minutes = 30;
    let seconds = 0;

    const timerElement = document.getElementById("timer");

    const interval = setInterval(() => {
        if (minutes === 0 && seconds === 0) {
            clearInterval(interval);
            timerElement.innerText = "Delivered ✅";
            return;
        }

        if (seconds === 0) {
            minutes--;
            seconds = 59;
        } else {
            seconds--;
        }

        timerElement.innerText =
            String(minutes).padStart(2, "0") + ":" +
            String(seconds).padStart(2, "0");
    }, 1000);
</script>

</body>
</html>

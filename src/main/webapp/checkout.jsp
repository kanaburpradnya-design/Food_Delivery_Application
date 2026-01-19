<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Arial, sans-serif;
        background-color: #f5f5f5;
    }

    .checkout-container {
        max-width: 500px;
        margin: 40px auto;
        background: #ffffff;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        padding: 25px;
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }

    .form-group {
        margin-bottom: 15px;
    }

    label {
        display: block;
        font-size: 14px;
        font-weight: 600;
        color: #555;
        margin-bottom: 6px;
    }

    input[type="text"],
    input[type="tel"],
    textarea {
        width: 100%;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
        outline: none;
    }

    input:focus,
    textarea:focus {
        border-color: #fc8019;
    }

    textarea {
        resize: none;
        height: 80px;
    }

    /* ✅ PAYMENT OPTIONS FIX */
    .payment-options {
        display: flex;
        flex-direction: column;
        gap: 10px;
        margin-top: 5px;
    }

    .payment-option {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 8px;
        cursor: pointer;
        font-size: 14px;
    }

    .payment-option input[type="radio"] {
        accent-color: #fc8019;
        cursor: pointer;
    }

    .payment-option:hover {
        background-color: #fff3e8;
        border-color: #fc8019;
    }

    .place-order-btn {
        margin-top: 20px;
        width: 100%;
        background-color: #fc8019;
        color: white;
        border: none;
        padding: 14px;
        font-size: 16px;
        font-weight: bold;
        border-radius: 10px;
        cursor: pointer;
    }

    .place-order-btn:hover {
        background-color: #e96b0b;
    }
</style>

</head>
<body>

<div class="checkout-container">
    <h2>Checkout</h2>

    <!-- ✅ FORM ACTION MATCHES SERVLET -->
    <form action="checkout" method="post">

        <div class="form-group">
            <label>Full Name</label>
            <input type="text" name="name" placeholder="Enter your name" required>
        </div>

        <div class="form-group">
            <label>Mobile Number</label>
            <input type="tel" name="mobile" placeholder="10-digit mobile number" required>
        </div>

        <div class="form-group">
            <label>Alternate Mobile Number</label>
            <input type="tel" name="altMobile" placeholder="Optional">
        </div>

        <div class="form-group">
            <label>Delivery Address</label>
            <textarea name="address" placeholder="House No, Street, Area" required></textarea>
        </div>

        <div class="form-group">
            <label>Pincode</label>
            <input type="text" name="pincode" placeholder="Enter pincode" required>
        </div>

        <div class="form-group">
            <label>Payment Method</label>

            <div class="payment-options">

                <label class="payment-option">
                    <input type="radio" name="paymentMethod" value="UPI" required>
                    UPI (Google Pay / PhonePe / Paytm)
                </label>

                <label class="payment-option">
                    <input type="radio" name="paymentMethod" value="Card">
                    Credit / Debit Card
                </label>

                <label class="payment-option">
                    <input type="radio" name="paymentMethod" value="Cash on Delivery">
                    Cash on Delivery
                </label>

            </div>
        </div>

        <button type="submit" class="place-order-btn">
            Place Order
        </button>

    </form>
</div>

</body>
</html>

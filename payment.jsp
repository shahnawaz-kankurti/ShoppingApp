<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Secure Payment</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f7f8fa;
            font-family: Arial, sans-serif;
        }
        .payment-card {
            max-width: 420px;
            margin: 80px auto;
            padding: 25px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }
        .amount-box {
            background: #f1f3f5;
            border-radius: 8px;
            padding: 10px;
            text-align: center;
            font-size: 1.2rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 20px;
        }
        .btn-pay {
            background-color: #1a73e8;
            color: white;
            font-weight: bold;
            border-radius: 6px;
        }
        .btn-pay:hover {
            background-color: #155fc1;
        }
    </style>
</head>

<body>

<div class="payment-card">
    <h4 class="text-center mb-3">💳 Secure Payment</h4>

    <div class="amount-box">
        Amount to Pay: ₹<%= request.getParameter("amount") %>
    </div>

    <form action="payment" method="post">
        <input type="hidden" name="productId" value="<%= request.getParameter("product_id") %>">
        <input type="hidden" name="amount" value="<%= request.getParameter("amount") %>">

        <div class="mb-3">
            <label class="form-label">Card Number</label>
            <input type="text" name="cardNumber" class="form-control" placeholder="1234 5678 9012 3456" required>
        </div>

        <div class="row mb-3">
            <div class="col">
                <label class="form-label">Expiry (MM/YY)</label>
                <input type="text" name="expiry" class="form-control" placeholder="MM/YY" required>
            </div>
            <div class="col">
                <label class="form-label">CVV</label>
                <input type="password" name="cvv" class="form-control" placeholder="123" required>
            </div>
        </div>

        <button type="submit" class="btn btn-pay w-100">Pay Now</button>
    </form>

    <div class="text-center mt-3" style="font-size: 0.9rem; color: gray;">
        🔒 100% Secure & Encrypted Payment
    </div>
</div>

</body>
</html>

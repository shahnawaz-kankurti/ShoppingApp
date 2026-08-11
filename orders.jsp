<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>

<%
    List<Map<String, Object>> orders = (List<Map<String, Object>>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<link
  href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
  rel="stylesheet">
    <meta charset="UTF-8">
    <title>Your Orders - MyShop</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: Arial, sans-serif;
            background-color: #f7f7f7;
        }

        /* Header */
        .header {
            background-color: #222;
            color: #fff;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h2 {
            margin: 0;
        }

        .nav a {
            color: #fff;
            margin-left: 20px;
            text-decoration: none;
            font-weight: bold;
            transition: color 0.2s ease;
        }

        .nav a:hover {
            color: #ddd;
        }

        /* Table styling */
        .container {
            padding: 30px;
            max-width: 1100px;
            margin: auto;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            background: #fff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            border-radius: 5px;
            overflow: hidden;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #f4f4f4;
            font-weight: bold;
        }

        tr:hover td {
            background-color: #fafafa;
        }

        .no-orders {
            text-align: center;
            padding: 30px;
            color: #666;
            background: #fff;
            border-radius: 5px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }

        /* Footer */
        footer {
            background-color: #222;
            color: #ccc;
            text-align: center;
            padding: 15px;
            margin-top: 40px;
        }
    </style>
</head>
<body>

    <!-- Header -->
    <div class="header">
        <h2>🛒 MyShop</h2>
        <div class="nav">
            <a href="index.jsp">Home</a>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
        </div>
    </div>

    <!-- Content -->
    <div class="container">
        <h3 style="margin-bottom: 20px;">Your Orders</h3>

        <%
            if (orders == null || orders.isEmpty()) {
        %>
            <p class="no-orders">You have no orders yet.</p>
        <%
            } else {
        %>
        <table>
            <tr>
                <th>Product</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Order Date</th>
                <th>Delivery Date</th>
            </tr>
            <%
                for (Map<String, Object> o : orders) {
            %>
            <tr>
                <td><%= o.get("pname") %></td>
                <td>₹<%= o.get("pprice") %></td>
                <td><%= o.get("quantity") %></td>
                <td><%= o.get("order_date") %></td>
                <td><%= o.get("delivery_date") != null ? o.get("delivery_date") : "Pending" %></td>
            </tr>
            <% } %>
        </table>
        <% } %>
    </div>

    <!-- Footer -->
    <footer>
        &copy; 2025 MyShop. All rights reserved.
    </footer>

</body>
</html>

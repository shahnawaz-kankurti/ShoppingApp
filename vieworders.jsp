<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String adminName = (String) session.getAttribute("adminName");
    if (adminName == null) {
        response.sendRedirect("admin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <meta charset="UTF-8" />
    <title>Orders List - Admin</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background-color: #f7f7f7; }

        .header {
            background-color: #222;
            color: #fff;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h2 { margin: 0; }
        .nav a {
            color: #fff;
            margin-left: 20px;
            text-decoration: none;
            font-weight: bold;
            transition: color 0.2s ease;
        }
        .nav a:hover { color: #ddd; }

        .container {
            max-width: 1200px;
            margin: 30px auto;
            background: #fff;
            padding: 20px 30px;
            border-radius: 6px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        h2 { 
            margin-bottom: 20px; 
            color: #222; 
            text-align: center;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            padding: 12px 15px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th { 
            background-color: #222; 
            color: #fff; 
        }
        tr:nth-child(even) { background-color: #f2f2f2; }
        tr:hover { background-color: #e6e6e6; }
        .no-data { 
            text-align: center; 
            padding: 30px; 
            color: #777; 
            font-size: 16px;
        }
        .badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
        }
        .badge-success { background: #28a745; color: white; }
        .badge-warning { background: #ffc107; color: #222; }
        .badge-danger { background: #dc3545; color: white; }

        footer {
            background-color: #222;
            color: #ccc;
            text-align: center;
            padding: 15px;
            margin-top: 40px;
            font-size: 14px;
        }
        .row-number {
            font-weight: bold;
            color: #666;
        }
    </style>
</head>
<body>

    <div class="header">
        <h2>🛒 MyShop - Admin</h2>
        <div class="nav">
            <a href="adminhome.jsp">Dashboard</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>

    <div class="container">
        <h2>📦 All Orders</h2>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>User ID</th>
                    <th>Product</th>
                    <th>Quantity</th>
                    <th>Order Date</th>
                    <th>Delivery Date</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
            <%
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/shopping", "root", "root123"
                    );
                    
                    // Get all columns from orders table
                    String sql = "SELECT o.*, p.pname FROM orders o " +
                                "LEFT JOIN product p ON o.product_id = p.pid " +
                                "ORDER BY o.order_date DESC";
                    
                    pstmt = conn.prepareStatement(sql);
                    rs = pstmt.executeQuery();

                    // Get column names
                    ResultSetMetaData rsmd = rs.getMetaData();
                    int columnCount = rsmd.getColumnCount();
                    
                    // Store column names
                    String[] columnNames = new String[columnCount];
                    for (int i = 1; i <= columnCount; i++) {
                        columnNames[i-1] = rsmd.getColumnName(i);
                    }

                    int rowNum = 0;
                    boolean hasData = false;
                    while (rs.next()) {
                        hasData = true;
                        rowNum++;
                        
                        // Try to get values using different possible column names
                        int orderId = 0;
                        try {
                            // Try to get order_id or id
                            orderId = rs.getInt("id");
                        } catch (Exception e) {
                            try {
                                orderId = rs.getInt("order_id");
                            } catch (Exception e2) {
                                orderId = rowNum; // Use row number as fallback
                            }
                        }
                        
                        int userId = 0;
                        try {
                            userId = rs.getInt("user_id");
                        } catch (Exception e) {
                            userId = 0;
                        }
                        
                        int productId = 0;
                        String productName = "";
                        try {
                            productId = rs.getInt("product_id");
                            productName = rs.getString("pname");
                            if (productName == null) {
                                productName = "Product #" + productId;
                            }
                        } catch (Exception e) {
                            productName = "Unknown";
                        }
                        
                        int quantity = 0;
                        try {
                            quantity = rs.getInt("quantity");
                        } catch (Exception e) {
                            quantity = 1;
                        }
                        
                        Timestamp orderDate = null;
                        try {
                            orderDate = rs.getTimestamp("order_date");
                        } catch (Exception e) {
                            orderDate = new Timestamp(System.currentTimeMillis());
                        }
                        
                        Timestamp deliveryDate = null;
                        try {
                            deliveryDate = rs.getTimestamp("delivery_date");
                        } catch (Exception e) {
                            deliveryDate = null;
                        }
                        
                        // Determine status
                        String status = "Processing";
                        String badgeClass = "badge-warning";
                        
                        if (deliveryDate != null) {
                            Timestamp currentTimestamp = new Timestamp(System.currentTimeMillis());
                            if (deliveryDate.before(currentTimestamp)) {
                                status = "Delivered";
                                badgeClass = "badge-success";
                            } else {
                                status = "In Transit";
                                badgeClass = "badge-warning";
                            }
                        }
            %>
                        <tr>
                            <td class="row-number"><%= rowNum %></td>
                            <td><%= userId %></td>
                            <td><%= productName %></td>
                            <td><%= quantity %></td>
                            <td><%= orderDate != null ? orderDate : "N/A" %></td>
                            <td><%= deliveryDate != null ? deliveryDate : "Pending" %></td>
                            <td><span class="badge <%= badgeClass %>"><%= status %></span></td>
                        </tr>
            <%
                    }
                    if (!hasData) {
            %>
                        <tr>
                            <td colspan="7" class="no-data">📭 No orders found.</td>
                        </tr>
            <%
                    }
                } catch(Exception e) {
                    e.printStackTrace();
            %>
                    <tr>
                        <td colspan="7" class="no-data" style="color: red;">
                            Error: <%= e.getMessage() %>
                        </td>
                    </tr>
            <%
                } finally {
                    try { if(rs != null) rs.close(); } catch(Exception e) {}
                    try { if(pstmt != null) pstmt.close(); } catch(Exception e) {}
                    try { if(conn != null) conn.close(); } catch(Exception e) {}
                }
            %>
            </tbody>
        </table>
    </div>

    <footer>
        &copy; 2025 MyShop. All rights reserved.
    </footer>

</body>
</html>
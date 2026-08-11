package com.shop.servlet;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/orders")
public class OrdersServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = Integer.parseInt(session.getAttribute("userId").toString());

        List<Map<String, Object>> orders = new ArrayList<>();

        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/shopping", "root", "root123")) {

            PreparedStatement ps = con.prepareStatement(
                "SELECT p.pname, p.image, p.pprice, o.quantity, o.order_date, o.delivery_date " +
                "FROM orders o JOIN product p ON o.product_id = p.pid " +
                "WHERE o.user_id = ? ORDER BY o.order_date DESC"
            );
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> order = new HashMap<>();
                order.put("pname", rs.getString("pname"));
                order.put("image", rs.getBytes("image"));
                order.put("pprice", rs.getDouble("pprice"));
                order.put("quantity", rs.getInt("quantity"));
                order.put("order_date", rs.getTimestamp("order_date"));
                order.put("delivery_date", rs.getTimestamp("delivery_date"));
                orders.add(order);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }

        request.setAttribute("orders", orders);
        request.getRequestDispatcher("orders.jsp").forward(request, response);
    }
}

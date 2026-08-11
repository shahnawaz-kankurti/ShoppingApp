package com.shop.servlet;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection con = DriverManager.getConnection(
                     "jdbc:mysql://localhost:3306/shopping", "root", "root123");
             PreparedStatement ps = con.prepareStatement(
                     "SELECT * FROM users WHERE email=? AND password=? AND role='admin'")) {

            Class.forName("com.mysql.cj.jdbc.Driver");

            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    HttpSession session = request.getSession();
                    session.setAttribute("adminName", rs.getString("name"));
                    response.sendRedirect("adminhome.jsp");
                } else {
                    request.setAttribute("message", "Invalid admin credentials!");
                    request.getRequestDispatcher("adminlogin.jsp").forward(request, response);
                }
            }
        } catch (Exception e) {
        	 request.setAttribute("message", "Error: " + e.getMessage());
             RequestDispatcher rd = request.getRequestDispatcher("admin.jsp");
             rd.forward(request, response);
        }
    }
}

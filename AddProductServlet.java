package com.shop.servlet;

import java.io.*;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addproduct")
public class AddProductServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String pname = request.getParameter("pname");
        String ptype = request.getParameter("ptype");
        String pinfo = request.getParameter("pinfo");
        String pprice = request.getParameter("pprice");
        String qtyParam = request.getParameter("pquantity");
        Integer pquantity = (qtyParam != null && !qtyParam.isEmpty()) ? Integer.parseInt(qtyParam) : 0;
        String imageUrl = request.getParameter("image");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/shopping", "root", "root123");

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO product (pname, ptype, pinfo, pprice, pquantity, image) VALUES (?, ?, ?, ?, ?, ?)");
            ps.setString(1, pname);
            ps.setString(2, ptype);
            ps.setString(3, pinfo);
            ps.setString(4, pprice);
            ps.setInt(5, pquantity);
            ps.setString(6, imageUrl); // ✅ Fixed index

            int rows = ps.executeUpdate();
            request.setAttribute("message", rows > 0
                    ? "Product added successfully!"
                    : "Failed to add product.");

            con.close();
        } catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("addproduct.jsp");
        rd.forward(request, response);
    }
}

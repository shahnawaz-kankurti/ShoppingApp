package com.shop.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet 
{
	public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		
		try {
			 Class.forName("com.mysql.cj.jdbc.Driver");
			  Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shopping", "root", "root123");
			  PreparedStatement ps=con.prepareStatement("INSERT INTO users (name, email, password) VALUES (?, ?, ?)");
			  ps.setString(1, name);
	           ps.setString(2, email);
	            ps.setString(3, password);

	            int rows = ps.executeUpdate();

	            if (rows > 0) {
	                request.setAttribute("message", "Registration successful! Please log in.");
	                RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
	                rd.forward(request, response);
	            } else {
	                request.setAttribute("message", "Failed to register.");
	                RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
	                rd.forward(request, response);
	            }


		} catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
		}
		 RequestDispatcher rd = request.getRequestDispatcher("/register.jsp");
	     rd.forward(request, response);
	}
}

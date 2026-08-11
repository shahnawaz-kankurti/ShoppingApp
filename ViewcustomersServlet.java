package com.shop.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/viewcust")
public class ViewcustomersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Database connection details
    private static final String JDBC_URL ="jdbc:mysql://localhost:3306/shopping";

    private static final String JDBC_USER = "root";

    private static final String JDBC_PASSWORD = "root123";


    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        List<String[]> customers = new ArrayList<>();

        String sql =
                "SELECT id, name, email " +
                "FROM users " +
                "WHERE role = 'user'";

        try {

            // Load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");


            // Create database connection
            try (Connection con = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);

                 PreparedStatement ps = con.prepareStatement(sql);

                 ResultSet rs = ps.executeQuery()) {


                // Read customers
                while (rs.next()) {

                    String[] userData = new String[3];

                    userData[0] =
                            rs.getString("id");

                    userData[1] =
                            rs.getString("name");

                    userData[2] =
                            rs.getString("email");

                    customers.add(userData);
                }
            }


        } catch (Exception e) {

            e.printStackTrace();

            req.setAttribute(
                    "error",
                    "Unable to load customers: "
                    + e.getMessage()
            );
        }


        // Send customer list to JSP
        req.setAttribute(
                "customersList",
                customers
        );


        // IMPORTANT:
        // Use / before JSP name
        RequestDispatcher rd =
                req.getRequestDispatcher( "/viewcustomers.jsp");

        rd.forward(req, resp);
    }
}
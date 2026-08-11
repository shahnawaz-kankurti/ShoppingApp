<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String adminName = (String) session.getAttribute("adminName");

    if (adminName == null) {
        response.sendRedirect("admin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>MyShop - Admin Panel</title>

    <style>

        /* =========================
           BODY
           ========================= */

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f7f7f7;
        }


        /* =========================
           HEADER
           ========================= */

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


        /* =========================
           NAVIGATION
           ========================= */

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


        /* =========================
           CONTAINER
           ========================= */

        .container {
            padding: 40px;

            max-width: 900px;

            margin: 40px auto;
        }


        .container h3 {
            text-align: center;

            font-size: 26px;

            margin-bottom: 30px;
        }


        /* =========================
           ADMIN MENU
           ========================= */

        ul {
            list-style: none;

            padding: 0;

            margin: 20px auto;

            max-width: 700px;
        }


        ul li {
            background-color: #fff;

            padding: 20px;

            margin-bottom: 15px;

            border-radius: 8px;

            border: 1px solid #ddd;

            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);

            transition: transform 0.2s ease,
                        box-shadow 0.2s ease;
        }


        ul li:hover {
            transform: translateY(-3px);

            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.12);
        }


        ul li a {
            display: block;

            text-decoration: none;

            color: #222;

            font-size: 18px;

            font-weight: bold;
        }


        ul li a:hover {
            color: #ff9800;
        }


        /* =========================
           LOGOUT BUTTON
           ========================= */

        .logout {
            background-color: #e53935;

            padding: 10px 18px;

            border-radius: 5px;
        }


        .logout:hover {
            color: white !important;

            background-color: #c62828;
        }


        /* =========================
           FOOTER
           ========================= */

        footer {
            background-color: #222;

            color: #ccc;

            text-align: center;

            padding: 15px;

            margin-top: 60px;
        }

    </style>

</head>


<body>


    <!-- =========================
         HEADER
         ========================= -->

    <div class="header">

        <h2>
            🛒 MyShop - Admin Panel
        </h2>


        <div class="nav">

            <a href="logout.jsp" class="logout">
                Logout
            </a>

        </div>

    </div>



    <!-- =========================
         ADMIN CONTENT
         ========================= -->

    <div class="container">


        <h3>
            Welcome, <%= adminName %> (Admin)
        </h3>


        <ul>


            <!-- ADD PRODUCT -->

            <li>

                <a href="addproduct.jsp">
                    ➕ Add New Product
                </a>

            </li>


            <!-- VIEW ORDERS -->

            <li>

                <a href="vieworders.jsp">
                    📦 View All Orders
                </a>

            </li>


            <!-- VIEW CUSTOMERS -->

            <li>

                <a href="viewcust">
                    👥 View All Customers
                </a>

            </li>


        </ul>

    </div>



    <!-- =========================
         FOOTER
         ========================= -->

    <footer>

        &copy; 2025 MyShop Admin Dashboard.
        All rights reserved.

    </footer>


</body>

</html>
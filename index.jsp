<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.shop.servlet.Product"%>

<%
List<Product> products = (List<Product>) request.getAttribute("products");

if (products == null) {
	response.sendRedirect("products");
	return;
}

String user = (String) session.getAttribute("userName");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>MyShop</title>

<style>
* {
	box-sizing: border-box;
}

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
	color: white;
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
.nav {
	display: flex;
	align-items: center;
}

.nav a {
	color: white;
	margin-left: 25px;
	text-decoration: none;
	font-weight: bold;
}

.nav a:hover {
	color: #ddd;
}

/* =========================
           ADMIN LOGIN BUTTON
           ========================= */
.admin-login {
	background-color: #ff9800;
	color: white !important;
	padding: 10px 18px;
	border-radius: 6px;
	margin-left: 25px;
}

.admin-login:hover {
	background-color: #e68900;
}

/* =========================
           SLIDER
           ========================= */
.slider-container {
	width: 100%;
	max-width: 1200px;
	height: 300px;
	margin: 25px auto;
	position: relative;
	overflow: hidden;
	border-radius: 10px;
	background-color: white;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.15);
}

.slide {
	display: none;
	width: 100%;
	height: 300px;
	position: relative;
}

.slide img {
	width: 100%;
	height: 300px;
	object-fit: cover;
}

.slide-text {
	position: absolute;
	bottom: 25px;
	left: 40px;
	background: rgba(0, 0, 0, 0.65);
	color: white;
	padding: 12px 20px;
	border-radius: 5px;
	font-size: 24px;
	font-weight: bold;
}

/* Slider arrows */
.prev, .next {
	position: absolute;
	top: 50%;
	transform: translateY(-50%);
	background-color: rgba(0, 0, 0, 0.55);
	color: white;
	border: none;
	padding: 12px 18px;
	font-size: 24px;
	cursor: pointer;
	border-radius: 5px;
	z-index: 10;
}

.prev {
	left: 15px;
}

.next {
	right: 15px;
}

.prev:hover, .next:hover {
	background-color: rgba(0, 0, 0, 0.8);
}

/* =========================
           SLIDER DOTS
           ========================= */
.dots {
	text-align: center;
	margin-top: 10px;
}

.dot {
	height: 10px;
	width: 10px;
	margin: 0 4px;
	background-color: #bbb;
	border-radius: 50%;
	display: inline-block;
	cursor: pointer;
}

.active {
	background-color: #222;
}

/* =========================
           AVAILABLE PRODUCTS
           ========================= */
.container {
	width: 90%;
	max-width: 1200px;
	margin: 40px auto;
}

.container h2 {
	text-align: center;
	font-size: 30px;
	margin-bottom: 30px;
}

/* =========================
           PRODUCT LIST
           ========================= */
.products {
	display: flex;
	flex-wrap: wrap;
	justify-content: center;
	gap: 25px;
}

/* =========================
           PRODUCT CARD
           ========================= */
.product-card {
	width: 280px;
	background-color: white;
	padding: 20px;
	text-align: center;
	border-radius: 10px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.12);
	transition: transform 0.2s;
}

.product-card:hover {
	transform: translateY(-5px);
}

/* =========================
           PRODUCT IMAGE
           ========================= */
.product-image {
	width: 225px;
	height: 225px;
	object-fit: contain;
	border-radius: 5px;
	display: block;
	margin: auto;
}

/* =========================
           PRODUCT NAME
           ========================= */
.product-card h3 {
	font-size: 23px;
	margin: 15px 0 10px;
	color: #333;
}

/* =========================
           PRODUCT INFO
           ========================= */
.product-card p {
	color: #555;
	margin: 8px 0;
	font-size: 17px;
}

/* =========================
           PRICE
           ========================= */
.price {
	font-size: 20px !important;
	font-weight: bold;
	color: #222 !important;
}

/* =========================
           PRODUCT BUTTONS
           ========================= */
button {
	padding: 11px 15px;
	border: none;
	border-radius: 5px;
	color: white;
	font-size: 16px;
	cursor: pointer;
	margin: 5px;
}

.cart-button {
	background-color: #ff9800;
}

.buy-button {
	background-color: green;
}

button:hover {
	opacity: 0.85;
}

/* =========================
           FOOTER
           ========================= */
footer {
	background-color: #222;
	color: #ccc;
	text-align: center;
	padding: 18px;
	margin-top: 60px;
}
</style>

</head>


<body>


	<!-- =========================================
         HEADER
         ========================================= -->

	<div class="header">

		<h2>🛒 MyShop</h2>


		<div class="nav">

			<a href="index.jsp"> Home </a> <a href="login.jsp"> Login </a> <a
				href="register.jsp"> Register </a>

			<!-- ADMIN LOGIN -->

			<a href="admin.jsp" class="admin-login"> Admin Login </a>

		</div>

	</div>



	<!-- =========================================
         IMAGE SLIDER
         ========================================= -->

	<div class="slider-container">


		<!-- SLIDE 1 -->

		<div class="slide">

			<img
				src="https://images.unsplash.com/photo-1527814050087-3793815479db"
				alt="Gaming Mouse">

			<div class="slide-text">Gaming Accessories</div>

		</div>


		<!-- SLIDE 2 -->

		<div class="slide">

			<img
				src="https://images.unsplash.com/photo-1496181133206-80ce9b88a853"
				alt="Laptop">

			<div class="slide-text">Latest Laptops</div>

		</div>


		<!-- SLIDE 3 -->

		<div class="slide">

			<img src="https://images.unsplash.com/photo-1546435770-a3e426bf472b"
				alt="Headphones">

			<div class="slide-text">Premium Headphones</div>

		</div>


		<!-- SLIDE 4 -->

		<div class="slide">

			<img
				src="https://images.unsplash.com/photo-1523275335684-37898b6baf30"
				alt="Watch">

			<div class="slide-text">Smart Watches</div>

		</div>


		<!-- PREVIOUS BUTTON -->

		<button class="prev" onclick="changeSlide(-1)">&#10094;</button>


		<!-- NEXT BUTTON -->

		<button class="next" onclick="changeSlide(1)">&#10095;</button>

	</div>


	<!-- SLIDER DOTS -->

	<div class="dots">

		<span class="dot" onclick="currentSlide(1)"> </span> <span class="dot"
			onclick="currentSlide(2)"> </span> <span class="dot"
			onclick="currentSlide(3)"> </span> <span class="dot"
			onclick="currentSlide(4)"> </span>

	</div>



	<!-- =========================================
         PRODUCTS
         ========================================= -->

	<div class="container">

		<h2>Available Products</h2>


		<div class="products">


			<%
			if (products != null && !products.isEmpty()) {

				for (Product p : products) {

					/*
					 * Default image.
					 * This guarantees that the product card
					 * still displays an image even if the
					 * database image URL is empty/broken.
					 */

					String imgPath = "https://images.unsplash.com/photo-1527814050087-3793815479db";

					/*
					 * If database contains an image URL,
					 * use that URL.
					 */

					if (p.getImage() != null && !p.getImage().trim().isEmpty()) {

				imgPath = p.getImage();

					}
			%>


			<!-- PRODUCT CARD -->

			<div class="product-card">


				<!-- PRODUCT IMAGE -->

				<img class="product-image" src="<%=imgPath%>"
					alt="<%=p.getPname()%>">


				<!-- PRODUCT NAME -->

				<h3>
					<%=p.getPname()%>
				</h3>


				<!-- PRODUCT INFO -->

				<p>
					<%=p.getPinfo()%>
				</p>


				<!-- STOCK -->

				<p>
					InStock:
					<%=p.getPquantity()%>
				</p>


				<!-- PRICE -->

				<p class="price">
					₹<%=p.getPprice()%>
				</p>


				<!-- ADD TO CART -->

				<button class="cart-button" onclick="addToCart(<%=p.getPid()%>)">

					Add to Cart</button>


				<!-- BUY NOW -->

				<button class="buy-button"
					onclick="buynow(
                            <%=p.getPid()%>,
                            <%=p.getPprice()%>
                        )">

					Buy Now</button>


			</div>


			<%
			}

			} else {
			%>


			<p>No products available.</p>


			<%
			}
			%>


		</div>

	</div>



	<!-- =========================================
         FOOTER
         ========================================= -->

	<footer> &copy; 2025 MyShop. All rights reserved. </footer>



	<!-- =========================================
         JAVASCRIPT
         ========================================= -->

	<script>

        /* =========================
           SLIDER
           ========================= */

        let slideIndex = 1;


        showSlides(slideIndex);


        /*
         * Automatically change image
         * every 4 seconds.
         */

        setInterval(function() {

            changeSlide(1);

        }, 4000);


        /*
         * Next / Previous
         */

        function changeSlide(n) {

            showSlides(slideIndex += n);

        }


        /*
         * Select particular slide
         */

        function currentSlide(n) {

            showSlides(slideIndex = n);

        }


        /*
         * Display slide
         */

        function showSlides(n) {

            let slides =
                document.getElementsByClassName("slide");

            let dots =
                document.getElementsByClassName("dot");


            if (n > slides.length) {

                slideIndex = 1;

            }


            if (n < 1) {

                slideIndex = slides.length;

            }


            /*
             * Hide all slides
             */

            for (let i = 0; i < slides.length; i++) {

                slides[i].style.display = "none";

            }


            /*
             * Remove active from dots
             */

            for (let i = 0; i < dots.length; i++) {

                dots[i].className =
                    dots[i].className.replace(" active", "");

            }


            /*
             * Show current slide
             */

            slides[slideIndex - 1].style.display =
                "block";


            /*
             * Activate current dot
             */

            dots[slideIndex - 1].className +=
                " active";

        }



        /* =========================
           ADD TO CART
           ========================= */

           function addToCart(pid) {
        	    window.location.href = "${pageContext.request.contextPath}/addtocart?productId=" + pid;
        	}



        /* =========================
           BUY NOW
           ========================= */

           function buynow(pid, price) {
        	    window.location.href = "payment.jsp?product_id=" + pid + "&amount=" + price;
        	}

    </script>


</body>

</html>
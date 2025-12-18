<%@page import="org.apache.jasper.tagplugins.jstl.core.ForEach"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%@ page import = "java.util.*, com.tap.model.Restaurant" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FoodHub - Order Your Favorite Food</title>
    <style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #f5f5f5;
	opacity: 0;
    transform: translateY(20px);
    animation: pageLoad 0.8s ease-out forwards;
}

@keyframes pageLoad {
    to {
        opacity: 1;
        transform: translateY(0);
    }
}


.animate {
    opacity: 0;
    transform: translateY(30px);
    animation: fadeUp 0.9s ease-out forwards;
}

.animate.delay-1 { animation-delay: 0.2s; }
.animate.delay-2 { animation-delay: 0.4s; }
.animate.delay-3 { animation-delay: 0.6s; }
.animate.delay-4 { animation-delay: 0.8s; }

@keyframes fadeUp {
    to {
        opacity: 1;
        transform: translateY(0);
    }
}


/* Navbar Styles */
.navbar {
	background-color: #fff;
	padding: 1rem 2rem;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	position: sticky;
	top: 0;
	z-index: 1000;
}

.nav-container {
	max-width: 1200px;
	margin: 0 auto;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.logo {
	font-size: 1.8rem;
	font-weight: bold;
	color: #ff6b6b;
}

.nav-links {
	display: flex;
	gap: 2rem;
	list-style: none;
}

.nav-links a {
	text-decoration: none;
	color: #333;
	font-weight: 500;
	transition: color 0.3s;
}

.nav-links a:hover {
	color: #ff6b6b;
}

.nav-buttons {
	display: flex;
	gap: 1rem;
}

.btn {
	padding: 0.6rem 1.5rem;
	border: none;
	border-radius: 25px;
	cursor: pointer;
	font-weight: 500;
	transition: all 0.3s;
}

.btn-login {
	background-color: transparent;
	color: #333;
	border: 2px solid #333;
}

.btn-signup {
	background-color: #ff6b6b;
	color: white;
}

.btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
}

/* Hero Section */
.hero {
	background: linear-gradient(135deg, #ff6b6b 0%, #ffa06b 100%);
	color: white;
	padding: 3rem 2rem;
	text-align: center;
}

.hero h1 {
	font-size: 2.5rem;
	margin-bottom: 1rem;
}

.hero p {
	font-size: 1.2rem;
	margin-bottom: 2rem;
}

.search-bar {
	max-width: 600px;
	margin: 0 auto;
	display: flex;
	background-color: white;
	border-radius: 30px;
	overflow: hidden;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
}

.search-bar input {
	flex: 1;
	padding: 1rem 1.5rem;
	border: none;
	outline: none;
	font-size: 1rem;
}

.search-bar button {
	padding: 1rem 2rem;
	background-color: #ff6b6b;
	color: white;
	border: none;
	cursor: pointer;
	font-weight: 600;
	transition: background-color 0.3s;
}

.search-bar button:hover {
	background-color: #ff5252;
}

/* Filter Section */
.filters {
	max-width: 1200px;
	margin: 2rem auto;
	padding: 0 2rem;
	display: flex;
	gap: 1rem;
	flex-wrap: wrap;
}

.filter-btn {
	padding: 0.6rem 1.5rem;
	background-color: white;
	border: 2px solid #ddd;
	border-radius: 25px;
	cursor: pointer;
	transition: all 0.3s;
}

.filter-btn:hover {
	border-color: #ff6b6b;
	color: #ff6b6b;
}

/* Restaurant Cards Section */
.restaurants-section {
	max-width: 1200px;
	margin: 2rem auto;
	padding: 0 2rem;
}

.section-title {
	font-size: 2rem;
	margin-bottom: 2rem;
	color: #333;
}

.restaurant-grid {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
	gap: 2rem;
}

.restaurant-card {
	background-color: white;
	border-radius: 15px;
	overflow: hidden;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	transition: transform 0.3s, box-shadow 0.3s;
	cursor: pointer;
	height: 100%;
    display: flex;
    flex-direction: column;
}

.restaurant-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.restaurant-image {
	width: 100%;
	height: 200px;
	object-fit: cover;
}

.restaurant-info {
    padding: 1.5rem;
    display: flex;
    flex-direction: column;
    flex: 1;

}

.restaurant-header {
	display: flex;
	justify-content: space-between;
	align-items: start;
	margin-bottom: 0.8rem;
}

.restaurant-name {
	font-size: 1.3rem;
	font-weight: 600;
	color: #333;
}

.rating {
	display: flex;
	align-items: center;
	gap: 0.3rem;
	background-color: #48c479;
	color: white;
	padding: 0.3rem 0.6rem;
	border-radius: 8px;
	font-weight: 600;
	font-size: 0.9rem;
}

.star {
	font-size: 0.8rem;
}

.restaurant-description {
	color: #666;
	font-size: 0.95rem;
	margin-bottom: 1rem;
	line-height: 1.4;
	
	display: -webkit-box;
    -webkit-line-clamp: 3;   /* max 3 lines */
    -webkit-box-orient: vertical;
    overflow: hidden;
}

.restaurant-address {
	color: #888;
	font-size: 0.9rem;
	margin-bottom: 1rem;
	display: flex;
	align-items: center;
	gap: 0.5rem;
}

.restaurant-footer {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding-top: 1rem;
	border-top: 1px solid #eee;
	margin-top: auto;
}

.eta {
	color: #ff6b6b;
	font-weight: 600;
	font-size: 0.95rem;
}

.order-btn {
	padding: 0.5rem 1.2rem;
	background-color: #ff6b6b;
	color: white;
	border: none;
	border-radius: 20px;
	cursor: pointer;
	font-weight: 600;
	transition: background-color 0.3s;
}

.order-btn:hover {
	background-color: #ff5252;
}

/* Footer */
.footer {
	background: linear-gradient(135deg, #ff6b6b, #ffa06b);
    color: #fff;
	padding: 50px 20px 20px;
	font-family: 'Segoe UI', sans-serif;
}

.footer-container {
	max-width: 1200px;
	margin: auto;
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
	gap: 30px;
}

.footer h2, .footer h3 {
	color: #fff;
	margin-bottom: 15px;
}

.footer-brand p {
	max-width: 280px;
	line-height: 1.6;
}

.footer-links ul {
	list-style: none;
	padding: 0;
}

.footer-links ul li {
	margin-bottom: 8px;
}

.footer-links ul li a {
	color: #ccc;
	text-decoration: none;
	transition: 0.3s;
}

.footer-links ul li a:hover {
	color: #222;
	padding-left: 5px;
}

.footer-contact p {
	margin: 6px 0;
}

.footer-social .social-icons a {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	width: 38px;
	height: 38px;
	margin-right: 8px;
	border-radius: 50%;
	background: #222;
	color: #fff;
	transition: 0.3s;
	font-size: 16px;
}

.footer-social .social-icons a {
    background: rgba(255,255,255,0.2);
}

.footer-social .social-icons a:hover {
	background: #fff;
    color: #ff6b6b;
}

.footer-bottom {
	margin-top: 40px;
	border-top: 1px solid rgba(255,255,255,0.4);
	padding-top: 15px;
	display: flex;
	justify-content: space-between;
	flex-wrap: wrap;
	font-size: 14px;
}

/* Responsive Design */
@media ( max-width : 768px) {
	.nav-links {
		display: none;
	}
	.hero h1 {
		font-size: 2rem;
	}
	.restaurant-grid {
		grid-template-columns: 1fr;
	}
}

.profile-dropdown {
	position: relative;
}

.profile-icon {
	font-size: 1.8rem;
	cursor: pointer;
	padding: 8px 12px;
	border-radius: 50%;
	background: #fff;
	border: 2px solid #ff6b6b;
	color: #ff6b6b;
	transition: 0.3s;
}

.profile-icon:hover {
	background: #ff6b6b;
	color: #fff;
}

.dropdown-menu {
	position: absolute;
	right: 0;
	top: 45px;
	background: white;
	width: 160px;
	border-radius: 10px;
	padding: 10px 0;
	box-shadow: 0px 5px 20px rgba(0, 0, 0, 0.2);
	display: none;
	flex-direction: column;
}

.dropdown-menu a {
	padding: 10px 20px;
	display: block;
	text-decoration: none;
	color: #333;
	font-size: 0.95rem;
}

.dropdown-menu a:hover {
	background: #ff6b6b;
	color: #fff;
}

.restaurant-card {
    animation: cardPop 0.6s ease forwards;
    display: block;
    background: #fff;
    border-radius: 12px;
    padding: 15px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

@keyframes cardPop {
    from {
        opacity: 0;
        transform: scale(0.95);
    }
    to {
        opacity: 1;
        transform: scale(1);
    }
}

a {
    text-decoration: none;
    color: inherit;
}

</style>

 <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar" class="navbar animate delay-1">
        <div class="nav-container">
            <div class="logo">🍔 FoodHub</div>
            <ul class="nav-links">
                <li><a href="HomeServlet">Home</a></li>
                <li><a href="About.html">About</a></li>
                <li><a href="Contact.html">Contact</a></li>
            </ul>
            <div class="profile-dropdown">
    <div class="profile-icon">👤</div>

    <div class="dropdown-menu">
        <%
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null || userId == 0) {
        %>
            <!-- If user NOT logged in -->
            <a href="login.html">Login</a>
            <a href="register.jsp">Sign Up</a>
        <%
        } else {
        %>
            <!-- If user IS logged in -->
            <a href="MyAccountServlet">My Account</a>
            <a href="MyOrders.jsp">My Orders</a>
            <a href="LogoutServlet">Logout</a>
        <%
        }
        %>
    </div>
</div>


<script>
document.addEventListener("DOMContentLoaded", () => {
    const icon = document.querySelector(".profile-icon");
    const menu = document.querySelector(".dropdown-menu");

    icon.onclick = () => {
        menu.style.display = (menu.style.display === "flex") ? "none" : "flex";
    };

    // close when clicking outside
    document.addEventListener("click", function(event) {
        if (!icon.contains(event.target)) {
            menu.style.display = "none";
        }
    });
});
</script>


        </div>
    </nav>

    <!-- Hero Section -->
   <section class="hero animate delay-2">
    <h1>Order Food From Your Favorite Restaurants</h1>
    <p>Fast delivery • Fresh food • Best prices</p>

    <div class="search-bar">
        <input type="text" id="searchInput"
               placeholder="Search for restaurants or cuisines..."
               onkeyup="searchRestaurants()">
        <button onclick="searchRestaurants()">Search</button>
    </div>
</section>


    <!-- Filter Section -->
    <div class="filters" class="filters animate delay-3">
        <button class="filter-btn">All</button>
        <button class="filter-btn">Fast Food</button>
        <button class="filter-btn">Pizza</button>
        <button class="filter-btn">Burgers</button>
        <button class="filter-btn">Chinese</button>
        <button class="filter-btn">Indian</button>
        <button class="filter-btn">Desserts</button>
    </div>

    <!-- Restaurants Section -->
    <section class="restaurants-section" class="restaurants-section animate delay-4">
        <h2 class="section-title">Popular Restaurants Near You</h2>
        <div class="restaurant-grid">
        
      <%  List<Restaurant> allRestaurant = (List<Restaurant>)request.getAttribute("allRestaurant");
            		
          for(Restaurant restaurant: allRestaurant){
       %>
       
       
        <a href ="menu?restaurantId=<%=restaurant.getRestaurantId()%>">  
       
       
     
        <!-- Restaurant Card 1 -->
            <div class="restaurant-card" data-name = "<%=restaurant.getRestaurantName() %>"
            data-description= "<%= restaurant.getDescription() %>">
                <img src="<%=restaurant.getImageURL() %>"  alt="Restaurant" class="restaurant-image">
                <div class="restaurant-info">
                    <div class="restaurant-header">
                        <h3 class="restaurant-name"><%=restaurant.getRestaurantName() %></h3>
                        <div class="rating">
                            <span class="star">⭐</span>
                            <span><%= restaurant.getRating() %></span>
                        </div>
                    </div>
                    <p class="restaurant-description"><%= restaurant.getDescription() %></p>
                    <div class="restaurant-address">
                       <%= restaurant.getAddress() %>
                    </div>
                    <div class="restaurant-footer">
                        <span class="eta">⏱️ <%=restaurant.getDeliveryTime() %> mins</span>
                        <button class="order-btn">Order Now</button>
                    </div>
                </div>
            </div>
         </a>
            
        <%
        }
        %>
        
        
        
        <script>
function searchRestaurants() {
    let input = document.getElementById("searchInput").value.toLowerCase();
    let cards = document.getElementsByClassName("restaurant-card");

    for (let i = 0; i < cards.length; i++) {
        let name = cards[i].getAttribute("data-name").toLowerCase();
        let description = cards[i].getAttribute("data-description").toLowerCase();

        if (name.includes(input) || description.includes(input)) {
            cards[i].style.display = "block";
        } else {
            cards[i].style.display = "none";
        }
    }
}
</script>
        
        

            
    </section>

     <!-- Footer -->
<footer class="footer" class="footer animate delay-4">
    <div class="footer-container">

        <!-- Brand -->
        <div class="footer-brand">
            <h2>🍔 FoodHub</h2>
            <p>Your favorite food, delivered fast & fresh.</p>
        </div>

        <!-- Quick Links -->
        <div class="footer-links">
            <h3>Quick Links</h3>
            <ul>
                <li><a href="HomeServlet">Home</a></li>
                <li><a href="About.html">About Us</a></li>
                <li><a href="Contact.html">Contact</a></li>
            </ul>
        </div>

        <!-- Contact -->
        <div class="footer-contact">
            <h3>Contact</h3>
            <p>📍 Pune, India</p>
            <p>📞 +91 98765 4200</p>
            <p>✉ support@foodhub.com</p>
        </div>

        <!-- Social -->
        <div class="footer-social">
            <h3>Follow Us</h3>
            <div class="social-icons">
                <a href="#"><i class="fab fa-facebook-f"></i></a>
                <a href="#"><i class="fab fa-instagram"></i></a>
                <a href="#"><i class="fab fa-x-twitter"></i></a>
                <a href="#"><i class="fab fa-youtube"></i></a>
                <a href="#"><i class="fab fa-whatsapp"></i></a>
            </div>
        </div>

    </div>

    <!-- Bottom -->
    <div class="footer-bottom">
        <p>&copy; 2025 FoodHub. All rights reserved.</p>
        <p>Made with ❤️ for food lovers</p>
    </div>
</footer>

</body>
</html>
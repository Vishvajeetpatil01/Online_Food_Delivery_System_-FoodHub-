<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ page import = "java.util.*, com.tap.model.Menu, com.tap.model.Restaurant" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurant Menu - FoodHub</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f8f8;
        }

        /* Navbar */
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

        .back-btn {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            text-decoration: none;
            color: #333;
            font-weight: 500;
            transition: color 0.3s;
        }

        .back-btn:hover {
            color: #ff6b6b;
        }

        .cart-btn {
            position: relative;
            padding: 0.6rem 1.5rem;
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
        }

        .cart-badge {
            position: absolute;
            top: -8px;
            right: -8px;
            background-color: #fff;
            color: #ff6b6b;
            width: 24px;
            height: 24px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.8rem;
            font-weight: bold;
            border: 2px solid #ff6b6b;
        }

        /* Restaurant Header */
        .restaurant-header {
            background: linear-gradient(135deg, #ff6b6b 0%, #ffa06b 100%);
            color: white;
            padding: 2rem;
        }

        .restaurant-info-container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .restaurant-title {
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
        }

        .restaurant-meta {
            display: flex;
            gap: 2rem;
            align-items: center;
            margin-top: 1rem;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 1.1rem;
        }

        /* Menu Section */
        .menu-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }

        .menu-title {
            font-size: 2rem;
            color: #333;
        }

        .search-filter {
            display: flex;
            gap: 1rem;
        }

        .search-box {
            padding: 0.6rem 1.2rem;
            border: 2px solid #ddd;
            border-radius: 25px;
            outline: none;
            font-size: 1rem;
            width: 250px;
        }

        .filter-select {
            padding: 0.6rem 1.2rem;
            border: 2px solid #ddd;
            border-radius: 25px;
            outline: none;
            font-size: 1rem;
            cursor: pointer;
        }

        /* Menu Grid */
        .menu-grid {
            display: grid;
            gap: 1.5rem;
        }

        .menu-item {
            background-color: white;
            border-radius: 12px;
            padding: 1.5rem;
            display: flex;
            gap: 1.5rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            transition: all 0.3s;
            position: relative;
        }

        .menu-item:hover {
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.12);
            transform: translateY(-2px);
        }

        .menu-item.unavailable {
            opacity: 0.6;
        }

        .menu-item.unavailable::after {
            content: 'Currently Unavailable';
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background-color: rgba(0, 0, 0, 0.8);
            color: white;
            padding: 1rem 2rem;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1.1rem;
            z-index: 10;
        }

        .menu-image {
            width: 150px;
            height: 150px;
            object-fit: cover;
            border-radius: 10px;
            flex-shrink: 0;
        }

        .menu-details {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .item-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
        }

        .item-name {
            font-size: 1.4rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .veg-indicator {
            width: 18px;
            height: 18px;
            border: 2px solid;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 0.3rem;
        }

        .veg-indicator.veg {
            border-color: #0f8a3e;
        }

        .veg-indicator.non-veg {
            border-color: #d32f2f;
        }

        .veg-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
        }

        .veg .veg-dot {
            background-color: #0f8a3e;
        }

        .non-veg .veg-dot {
            background-color: #d32f2f;
        }

        .item-rating {
            display: flex;
            align-items: center;
            gap: 0.3rem;
            color: #0f8a3e;
            font-weight: 600;
            font-size: 0.95rem;
            margin-bottom: 0.8rem;
        }

        .item-description {
            color: #666;
            font-size: 0.95rem;
            line-height: 1.5;
            margin-bottom: 1rem;
        }

        .item-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .item-price {
            font-size: 1.5rem;
            font-weight: 700;
            color: #333;
        }

        .add-to-cart {
            padding: 0.7rem 2rem;
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s;
            text-transform: uppercase;
        }

        .add-to-cart:hover {
            background-color: #ff5252;
            transform: scale(1.05);
        }

        .add-to-cart:disabled {
            background-color: #ccc;
            cursor: not-allowed;
            transform: none;
        }

        .bestseller-badge {
            position: absolute;
            top: 1rem;
            right: 1rem;
            background-color: #ff6b6b;
            color: white;
            padding: 0.3rem 0.8rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .menu-item {
                flex-direction: column;
            }

            .menu-image {
                width: 100%;
                height: 200px;
            }

            .search-filter {
                flex-direction: column;
            }

            .search-box {
                width: 100%;
            }

            .restaurant-meta {
                flex-direction: column;
                align-items: flex-start;
                gap: 0.5rem;
            }
        }
        a {
    		text-decoration: none;
    		color: inherit;
		}
        
    </style>
</head>
<body>

<% Integer itemCount = (Integer)session.getAttribute("itemCount");
	if (itemCount == null){
		itemCount = 0;
	}
%>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="HomeServlet" class="back-btn">
                ← Back to Restaurants
            </a>
            <a href="cart.jsp" class="cart-btn">
   				 🛒 Cart
    		<span class="cart-badge"><%= itemCount %></span>
			</a>

        </div>
    </nav>


<%
	Restaurant restaurant = (Restaurant)request.getAttribute("restaurant");
%>




    <!-- Restaurant Header -->
    <div class="restaurant-header">
        <div class="restaurant-info-container">
            <h1 class="restaurant-title"><%= restaurant.getRestaurantName() %></h1>
            <p><%= restaurant.getDescription() %></p>
            <div class="restaurant-meta">
                <div class="meta-item">
                    <span>⭐</span>
                    <span><%= restaurant.getRating() %> (1200+ ratings)</span>
                </div>
                <div class="meta-item">
                    <span>⏱️</span>
                    <span><%= restaurant.getDeliveryTime() %> mins</span>
                </div>
                <div class="meta-item">
                    <span>💰</span>
                    <span>₹300 for two</span>
                </div>
            </div>
        </div>
    </div>

    <!-- Menu Section -->
    <div class="menu-container">
        <div class="section-header">
            <h2 class="menu-title">Menu</h2>
            <div class="search-filter">
                <input type="text" class="search-box" placeholder="Search for dishes...">
                <select class="filter-select">
                    <option value="all">All Items</option>
                    <option value="veg">Veg Only</option>
                    <option value="non-veg">Non-Veg</option>
                    <option value="bestseller">Bestsellers</option>
                </select>
            </div>
        </div>

        <div class="menu-grid">
            
            <!-- Menu Item  -->
            
  <%
      List<Menu> allMenuByRestaurantId =(List<Menu>)request.getAttribute("allMenuByRestaurantId");
                		
      for (Menu menu : allMenuByRestaurantId) {
  %>
            
            
            <div class="menu-item">
                <span class="bestseller-badge">⭐ Bestseller</span>
                <img src="<%= menu.getImageURL() %>" alt="<%= menu.getImageURL() %>" class="menu-image">
                <div class="menu-details">
                    <div>
                        <div class="item-header">
                            <div>
                                <div class="veg-indicator <%= menu.getMenuType() %>"> <!-- for non veg (non-veg) -->
                                    <div class="veg-dot"></div>
                                </div>
                                <h3 class="item-name"><%= menu.getMenuName() %></h3>
                            </div>
                        </div>
                        <div class="item-rating">
                            ⭐ 4.6 (250 ratings)
                        </div>
                        <p class="item-description"><%= menu.getDescription() %></p>
                    </div>
                    <div class="item-footer">
                        <span class="item-price">₹<%= menu.getPrice() %></span>
                        
                        
                        
                        
                        
                        
                        <form action="cart">
                        <input type="Hidden" name ="menuId" value="<%= menu.getMenuId() %>">
                        <input type="Hidden" name ="quantity" value="1">
                        <input type="Hidden" name="action" value="add">
                        <input type="submit" value="Add To Cart" class="add-to-cart"> 
                        </form>
                        
                        
                        

                        
                        

                        
                    </div>
                </div>
            </div>
            
            
      <% } %>
            
            
      
            
            
        </div>
    </div>

</body>
</html>
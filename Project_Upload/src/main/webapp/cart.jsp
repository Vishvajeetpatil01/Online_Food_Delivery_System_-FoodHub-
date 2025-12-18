<%@page import="com.tap.daoimpl.UserDaoImpl"%>
<%@page import="com.tap.daoimpl.MenuDaoImpl"%>
<%@page import="com.tap.daoimpl.RestaurantDaoImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%@ page import="com.tap.model.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart - FoodHub</title>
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
            max-width: 1400px;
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

        /* Main Container */
        .cart-container {
            max-width: 1400px;
            margin: 2rem auto;
            padding: 0 2rem;
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 2rem;
        }

        /* Cart Items Section */
        .cart-items-section {
            background-color: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }

        .cart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #f0f0f0;
        }

        .cart-title {
            font-size: 2rem;
            color: #333;
        }

        .item-count {
            color: #666;
            font-size: 1.1rem;
        }

        .clear-cart {
            background: none;
            border: 2px solid #ff6b6b;
            color: #ff6b6b;
            padding: 0.6rem 1.5rem;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
        }

        .clear-cart:hover {
            background-color: #ff6b6b;
            color: white;
        }

        /* Restaurant Info */
        .restaurant-info {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 1rem;
            background-color: #f8f8f8;
            border-radius: 8px;
            margin-bottom: 1.5rem;
        }

        .restaurant-icon {
            width: 50px;
            height: 50px;
            background-color: #ff6b6b;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            font-size: 1.5rem;
        }

        .restaurant-details h3 {
            font-size: 1.2rem;
            color: #333;
            margin-bottom: 0.3rem;
        }

        .restaurant-details p {
            color: #666;
            font-size: 0.9rem;
        }

        /* Cart Item */
        .cart-item {
            display: flex;
            gap: 1.5rem;
            padding: 1.5rem;
            border-bottom: 1px solid #f0f0f0;
            transition: background-color 0.3s;
        }

        .cart-item:hover {
            background-color: #fafafa;
        }

        .item-image {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 8px;
            flex-shrink: 0;
        }

        .item-details {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .veg-indicator {
            width: 16px;
            height: 16px;
            border: 2px solid;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-right: 0.5rem;
        }

        .veg-indicator.veg {
            border-color: #0f8a3e;
        }

        .veg-indicator.non-veg {
            border-color: #d32f2f;
        }

        .veg-dot {
            width: 6px;
            height: 6px;
            border-radius: 50%;
        }

        .veg .veg-dot {
            background-color: #0f8a3e;
        }

        .non-veg .veg-dot {
            background-color: #d32f2f;
        }

        .item-name {
            font-size: 1.2rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .item-price {
            font-size: 1.1rem;
            font-weight: 600;
            color: #333;
        }

        .item-controls {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .quantity-control {
            display: flex;
            align-items: center;
            gap: 1rem;
            background-color: #ff6b6b;
            border-radius: 8px;
            padding: 0.3rem 0.5rem;
        }

        .quantity-btn {
            background: none;
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
            padding: 0.2rem 0.8rem;
            transition: opacity 0.3s;
        }

        .quantity-btn:hover {
            opacity: 0.8;
        }

        .quantity {
            color: white;
            font-weight: 600;
            font-size: 1.1rem;
            min-width: 30px;
            text-align: center;
        }

        .remove-btn {
            background: none;
            border: none;
            color: #d32f2f;
            cursor: pointer;
            font-size: 1.5rem;
            padding: 0.5rem;
            transition: transform 0.3s;
        }

        .remove-btn:hover {
            transform: scale(1.2);
        }

        /* Empty Cart */
        .empty-cart {
            text-align: center;
            padding: 4rem 2rem;
        }

        .empty-cart-icon {
            font-size: 5rem;
            margin-bottom: 1rem;
            opacity: 0.3;
        }

        .empty-cart h3 {
            font-size: 1.5rem;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .empty-cart p {
            color: #666;
            margin-bottom: 2rem;
        }

        .browse-btn {
            padding: 0.8rem 2rem;
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .browse-btn:hover {
            background-color: #ff5252;
            transform: translateY(-2px);
        }

        /* Order Summary */
        .order-summary {
            background-color: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            height: fit-content;
            position: sticky;
            top: 100px;
        }

        .summary-title {
            font-size: 1.5rem;
            margin-bottom: 1.5rem;
            color: #333;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
            color: #666;
        }

        .summary-row.total {
            font-size: 1.3rem;
            font-weight: 700;
            color: #333;
            padding-top: 1rem;
            border-top: 2px solid #f0f0f0;
            margin-top: 1rem;
        }

        .savings {
            color: #0f8a3e;
            font-weight: 600;
        }

        /* Coupon Section */
        .coupon-section {
            margin: 1.5rem 0;
            padding: 1rem;
            background-color: #fff9e6;
            border-radius: 8px;
            border: 1px dashed #ffb800;
        }

        .coupon-input-group {
            display: flex;
            gap: 0.5rem;
            margin-top: 0.8rem;
        }

        .coupon-input {
            flex: 1;
            padding: 0.8rem;
            border: 2px solid #ddd;
            border-radius: 6px;
            outline: none;
            font-size: 1rem;
        }

        .apply-coupon-btn {
            padding: 0.8rem 1.5rem;
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: background-color 0.3s;
        }

        .apply-coupon-btn:hover {
            background-color: #ff5252;
        }

        /* Delivery Info */
        .delivery-info {
            padding: 1rem;
            background-color: #f0f8ff;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            border-left: 4px solid #2196f3;
        }

        .delivery-info p {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 0.5rem;
        }

        .delivery-address {
            font-weight: 600;
            color: #333;
            margin-top: 0.5rem;
        }

        .change-address {
            color: #ff6b6b;
            font-size: 0.9rem;
            text-decoration: none;
            font-weight: 600;
        }

        /* Checkout Button */
        .checkout-btn {
            width: 100%;
            padding: 1rem;
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .checkout-btn:hover {
            background-color: #ff5252;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(255, 107, 107, 0.3);
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .cart-container {
                grid-template-columns: 1fr;
            }

            .order-summary {
                position: static;
            }
        }

        @media (max-width: 768px) {
            .cart-item {
                flex-direction: column;
            }

            .item-image {
                width: 100%;
                height: 150px;
            }

            .cart-header {
                flex-direction: column;
                gap: 1rem;
                align-items: flex-start;
            }
        }
        
        a {
    		text-decoration: none;
    		color: inherit;
		}
        
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-container">
           <a href="HomeServlet" > <div  class="logo">🍔 FoodHub</div></a>
            <a href="menu?restaurantId=<%= session.getAttribute("restaurantId") %>" class="back-btn">
                ← Add More Items
            </a>
        </div>
    </nav>

    <!-- Cart Container -->
    <div class="cart-container">

        <!-- ITEMS SECTION -->
        <div class="cart-items-section">

            <%
            	Integer userId = (Integer)session.getAttribute("userId");
            	User user = null;
            	
            	if(userId != null){
            		UserDaoImpl userImpl = new UserDaoImpl();
                	user =  userImpl.getUser(userId);
            	}
            
                Cart cart = (Cart) session.getAttribute("cart");
                int itemCount = (cart == null) ? 0 : cart.getItems().size();
                
                session.setAttribute("itemCount", itemCount);
            %>

            <div class="cart-header">
                <div>
                    
                    <%if(userId != null){ %>  
                    <h1 class="cart-title">Hey <%= user.getUsername() %> Your Cart</h1>
                	<%} else{ %> 
                	<h1 class="cart-title">Hey User Your Cart</h1> 
                	<%} %>
                	
                	
                    <p class="item-count"><%= itemCount %> items</p>
                </div>
                <form action="cart" method="get">
                    <input type="hidden" name="action" value="clear">
                    <input type="hidden" name="restaurantId" value="<%= session.getAttribute("oldRestaurantId") %>">
                    <button class="clear-cart">Clear Cart</button>
                </form>
            </div>

<%
	RestaurantDaoImpl impl = new RestaurantDaoImpl();
	Restaurant restaurant  = new Restaurant("Please Select Restaurant", "No Items in Cart");
	if(session.getAttribute("oldRestaurantId") != null){
		restaurant = impl.getRestaurant((Integer)session.getAttribute("oldRestaurantId"));
	}
%>


            <!-- Restaurant Info -->
            <div class="restaurant-info">
                <div class="restaurant-icon">🍽️</div>
                <div class="restaurant-details">
                    <h3><%= restaurant.getRestaurantName() %></h3>
                    <p><%= restaurant.getDescription() %></p>
                </div>
            </div>

            <%
                double itemTotal = 0;
            
            	MenuDaoImpl menuImpl = new MenuDaoImpl();
            	

                if (cart != null && !cart.getItems().isEmpty()) {
                    for (CartItem item : cart.getItems().values()) {
                        itemTotal += item.getPrice() * item.getQuantity();
            %>
            

            <!-- CART ITEM -->
            <div class="cart-item">
                <img src="<%= menuImpl.getMenu(item.getItemId()).getImageURL() %>" class="item-image">

                <div class="item-details">
                    <div>
                        <div>
                            <span class="veg-indicator veg">
                                <span class="veg-dot"></span>
                            </span>
                            <span class="item-name"><%= item.getName() %></span>
                        </div>
                        <p class="item-price">₹<%= item.getPrice() %></p>
                    </div>

                    <div class="item-controls">
                        <div class="quantity-control">

                            <!-- Decrease Quantity -->
                            <form action="cart" method="get">
                                <input type="hidden" name="restaurantId" value="<%= session.getAttribute("oldRestaurantId") %>">
                                <input type="hidden" name="menuId" value="<%= item.getItemId() %>">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
                                <button class="quantity-btn" <% if(item.getQuantity()==1){ %> disabled <% } %> >−</button>
                            </form>

                            <span class="quantity"><%= item.getQuantity() %></span>

                            <!-- Increase Quantity -->
                            <form action="cart" method="get">
                                <input type="hidden" name="restaurantId" value="<%= session.getAttribute("oldRestaurantId") %>">
                                <input type="hidden" name="menuId" value="<%= item.getItemId() %>">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
                                <button class="quantity-btn">+</button>
                            </form>

                        </div>

                        <!-- Delete -->
                        <form action="cart" method="get">
                            <input type="hidden" name="restaurantId" value="<%= session.getAttribute("oldRestaurantId") %>">
                            <input type="hidden" name="menuId" value="<%= item.getItemId() %>">
                            <input type="hidden" name="action" value="delete">
                            <button class="remove-btn">🗑️</button>
                        </form>

                    </div>
                </div>
            </div>

            <% 
                    }
                } else { 
            %>

            <p style="text-align:center; margin-top:20px;">Your cart is empty.</p>
            

            <% } %>
            
           

        </div>  <!-- End Items Section -->

        <!-- ORDER SUMMARY -->
        <div class="order-summary">
            <h2 class="summary-title">Order Summary</h2>

            <%
                double delivery = 40;
                double platform = 5;
                double gst = itemTotal * 0.05;
                double discount = itemTotal * 0.10;
                double total = itemTotal + delivery + platform + gst - discount;
            %>

            <!-- Delivery Info -->
            <div class="delivery-info">
                <% if(user != null) {%>
                <p>📍 Delivering to</p>
                <p class="delivery-address"><%= user.getAddress() %></p>
                <a class="change-address">For Change Address Proceed to CheckOut</a>
                <%} else{ %>
                <p class="delivery-address">Hey User Login First</p>
                <%} %>
            </div>

            <!-- Coupon -->
            <div class="coupon-section">
                <p style="font-weight: 600;">🎉 Apply Coupon</p>
                <div class="coupon-input-group">
                    <input type="text" class="coupon-input" placeholder="Enter coupon code">
                    <button class="apply-coupon-btn">Apply</button>
                </div>
            </div>

            <!-- Summary Rows -->
            <div class="summary-row"><span>Item Total</span> <span>₹<%= itemTotal %></span></div>
            <div class="summary-row"><span>Delivery Fee</span> <span>₹<%= delivery %></span></div>
            <div class="summary-row"><span>Platform Fee</span> <span>₹<%= platform %></span></div>
            <div class="summary-row"><span>GST (5%)</span> <span>₹<%= String.format("%.2f", gst) %></span></div>
            <div class="summary-row savings"><span>Discount (10%)</span> <span>- ₹<%= String.format("%.2f", discount) %></span></div>

            <div class="summary-row total">
                <span>To Pay</span>
                <span>₹<%= String.format("%.2f", total) %></span>
            </div>

            <form action="Checkout.jsp" method = "post">
            
            <input type = "hidden" name = "itemTotal" value = "<%= itemTotal %>">
            <input type = "hidden" name = "deliveryFee" value = "<%= delivery %>">
            <input type = "hidden" name = "paymentMethod" value ="COD">
            <input type = "hidden" name = "platformFee" value = "<%= platform %>">
            <input type = "hidden" name = "gst" value = "<%= String.format("%.2f", gst) %>">
            <input type = "hidden" name = "discount" value = "<%= String.format("%.2f", discount) %>">
            <input type = "hidden" name = "totalAmount" value = "<%= String.format("%.2f", total) %>">
            
            <button class="checkout-btn">Proceed to Checkout</button>
            
            </form>

            <div style="margin-top: 1rem; background-color: #f0f8ff; padding:1rem; border-radius:8px;">
                <p>💰 You're saving ₹<%= String.format("%.2f", discount) %> on this order!</p>
            </div>
        </div>

    </div>

</body>
</html>
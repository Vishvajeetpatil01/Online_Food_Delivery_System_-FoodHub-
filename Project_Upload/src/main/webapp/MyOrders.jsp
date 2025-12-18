<%@page import="com.tap.daoimpl.MenuDaoImpl"%>
<%@page import="com.tap.daoimpl.OrderItemDaoImpl"%>
<%@page import="com.tap.daoimpl.RestaurantDaoImpl, java.time.format.DateTimeFormatter"%>
<%@page import="com.tap.daoimpl.OrdersDaoImpl, com.tap.model.*, java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - FoodHub</title>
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
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: bold;
            color: #ff6b6b;
        }

        .nav-link {
            color: #ff6b6b;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }

        .nav-link:hover {
            color: #ff5252;
        }

        /* Main Container */
        .orders-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        /* Page Header */
        .page-header {
            background-color: white;
            border-radius: 12px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }

        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-title {
            font-size: 2rem;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .page-subtitle {
            color: #666;
            font-size: 1rem;
        }

        /* Filter Tabs */
        .filter-tabs {
            display: flex;
            gap: 1rem;
            margin-top: 1.5rem;
            border-bottom: 2px solid #f0f0f0;
        }

        .filter-tab {
            padding: 0.8rem 1.5rem;
            background: none;
            border: none;
            cursor: pointer;
            font-weight: 600;
            color: #666;
            border-bottom: 3px solid transparent;
            transition: all 0.3s;
            font-size: 0.95rem;
        }

        .filter-tab:hover {
            color: #ff6b6b;
        }

        .filter-tab.active {
            color: #ff6b6b;
            border-bottom-color: #ff6b6b;
        }

        /* Order Card */
        .order-card {
            background-color: white;
            border-radius: 12px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            transition: all 0.3s;
        }

        .order-card:hover {
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.12);
            transform: translateY(-2px);
        }

        /* Order Header */
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 1rem;
            border-bottom: 1px solid #f0f0f0;
            margin-bottom: 1rem;
        }

        .order-info {
            flex: 1;
        }

        .restaurant-name {
            font-size: 1.3rem;
            font-weight: 700;
            color: #333;
            margin-bottom: 0.3rem;
        }

        .order-meta {
            display: flex;
            gap: 1.5rem;
            color: #666;
            font-size: 0.9rem;
        }

        .order-meta span {
            display: flex;
            align-items: center;
            gap: 0.3rem;
        }

        .status-badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.85rem;
            text-transform: uppercase;
        }

        .status-badge.delivered {
            background-color: #e8f5e9;
            color: #2e7d32;
        }

        .status-badge.preparing {
            background-color: #fff3e0;
            color: #f57c00;
        }

        .status-badge.on-the-way {
            background-color: #e3f2fd;
            color: #1976d2;
        }

        .status-badge.cancelled {
            background-color: #ffebee;
            color: #c62828;
        }

        /* Order Items */
        .order-items {
            margin: 1rem 0;
        }

        .order-item {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 0.8rem 0;
        }

        .item-image {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 8px;
            background-color: #f5f5f5;
        }

        .item-details {
            flex: 1;
        }

        .veg-indicator {
            width: 14px;
            height: 14px;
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
            font-weight: 600;
            color: #333;
            font-size: 0.95rem;
        }

        .item-qty {
            color: #666;
            font-size: 0.85rem;
        }

        .item-price {
            font-weight: 600;
            color: #333;
        }

        /* Order Footer */
        .order-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 1rem;
            border-top: 1px solid #f0f0f0;
            margin-top: 1rem;
        }

        .order-total {
            font-size: 1.1rem;
            color: #333;
        }

        .order-total span {
            font-weight: 700;
            font-size: 1.3rem;
            color: #ff6b6b;
        }

        .order-actions {
            display: flex;
            gap: 0.8rem;
        }

        .btn {
            padding: 0.7rem 1.5rem;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            font-size: 0.9rem;
        }

        .btn-primary {
            background-color: #ff6b6b;
            color: white;
        }

        .btn-primary:hover {
            background-color: #ff5252;
            transform: translateY(-2px);
        }

        .btn-secondary {
            background-color: white;
            color: #ff6b6b;
            border: 2px solid #ff6b6b;
        }

        .btn-secondary:hover {
            background-color: #fffafa;
            transform: translateY(-2px);
        }

        .btn-outline {
            background-color: white;
            color: #666;
            border: 2px solid #e0e0e0;
        }

        .btn-outline:hover {
            border-color: #ff6b6b;
            color: #ff6b6b;
        }

        /* Empty State */
        .empty-state {
            background-color: white;
            border-radius: 12px;
            padding: 4rem 2rem;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }

        .empty-icon {
            font-size: 5rem;
            margin-bottom: 1rem;
            opacity: 0.3;
        }

        .empty-title {
            font-size: 1.5rem;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .empty-subtitle {
            color: #666;
            margin-bottom: 2rem;
        }

        .browse-btn {
            padding: 1rem 2rem;
            background-color: #ff6b6b;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .browse-btn:hover {
            background-color: #ff5252;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(255, 107, 107, 0.4);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .orders-container {
                padding: 0 1rem;
                margin: 1rem auto;
            }

            .page-header {
                padding: 1.5rem;
            }

            .header-content {
                flex-direction: column;
                align-items: flex-start;
                gap: 1rem;
            }

            .page-title {
                font-size: 1.5rem;
            }

            .filter-tabs {
                overflow-x: auto;
                -webkit-overflow-scrolling: touch;
            }

            .filter-tab {
                white-space: nowrap;
            }

            .order-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 1rem;
            }

            .order-meta {
                flex-direction: column;
                gap: 0.5rem;
            }

            .order-footer {
                flex-direction: column;
                gap: 1rem;
                align-items: stretch;
            }

            .order-actions {
                flex-direction: column;
            }

            .btn {
                width: 100%;
                text-align: center;
            }

            .item-image {
                width: 50px;
                height: 50px;
            }
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">🍔 FoodHub</div>
            <a href="HomeServlet" class="nav-link">← Back to Home</a>
        </div>
    </nav>

    <!-- Main Container -->
    <div class="orders-container">
        <!-- Page Header -->
        <div class="page-header">
            <div class="header-content">
                <div>
                    <h1 class="page-title">My Orders</h1>
                    <p class="page-subtitle">View and manage your order history</p>
                </div>
            </div>
        </div>

        <!-- Order Cards -->
        
        <% 
        Integer userId = (Integer)session.getAttribute("userId");
        
        OrdersDaoImpl orderImpl =  new OrdersDaoImpl();
        List<Orders> list = orderImpl.getAllOrdersByUser(userId);
        
        OrderItemDaoImpl orderItemImpl = new OrderItemDaoImpl();
       
        
        
        %>
        
        
        <% 
        
        for(Orders order:list){
        	
        	List<OrderItem> itemList = orderItemImpl.getAllOrderItem(order.getOrderId());
        %>
     

        <!-- Order 3 - Preparing -->
        <div class="order-card">
            <div class="order-header">
                <div class="order-info">
                    <h3 class="restaurant-name"><%= new RestaurantDaoImpl().getRestaurant(order.getRestaurantId()).getRestaurantName() %></h3>
                    <div class="order-meta">
                        <span>📅 <%= order.getDate().toLocalDateTime().toLocalDate().format(DateTimeFormatter.ofPattern("dd MMM yyyy", Locale.ENGLISH)) %></span>
                        <span>🆔 Order #<%= order.getOrderId() %></span>
                        <span>💳 <%= order.getPaymentMethod() %></span>
                    </div>
                </div>
                <span class="status-badge preparing">🍳 <% if(order.getStatus().equalsIgnoreCase("Pending")) {%> Preparing <%} else { %>This Order is Cancelled <%} %></span>
            </div>
            
         
         <% 
         
         
         
         for(OrderItem item : itemList){
         
         %>

            <div class="order-items">
                <div class="order-item">
                    <img src="<%= new MenuDaoImpl().getMenu(item.getMenuId()).getImageURL() %>" alt="Food" class="item-image">
                    <div class="item-details">
                        <div>
                            <span class="item-name"><%= item.getItemName() %></span>
                        </div>
                        <div class="item-qty">Qty: <%= item.getQuantity() %></div>
                    </div>
                    <span class="item-price">₹<%= item.getTotalAmount() %></span>
                </div>

		<%} %>

               

            <div class="order-footer">
                <div class="order-total">
                    Total: <span>₹<%= order.getTotalAmount() %></span>
                </div>
                <div class="order-actions">
                    
                    <form action="CancelOrder" method = "post">
                    	 <input type="hidden" name = "orderId" value ="<%= order.getOrderId() %>">
                    	 <%if(order.getStatus().equalsIgnoreCase("Pending")) { %>
	                   	 <input class="btn btn-secondary" type ="submit" value = "Cancel Order">
	                   	 <%} %>
                    </form>
                   
                </div>
            </div>
        </div>
         </div>

   <%} %>

            

   

</body>
</html>
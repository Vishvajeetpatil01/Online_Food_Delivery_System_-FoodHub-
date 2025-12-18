<%@page import="com.tap.daoimpl.OrderItemDaoImpl"%>
<%@page import="com.tap.daoimpl.RestaurantDaoImpl"%>
<%@page import="com.tap.daoimpl.OrdersDaoImpl, com.tap.model.*, java.util.*, java.time.format.DateTimeFormatter"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmation - FoodHub</title>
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
        .confirmation-container {
            max-width: 900px;
            margin: 2rem auto;
            padding: 0 2rem;
        }

        /* Success Card */
        .success-card {
            background-color: white;
            border-radius: 12px;
            padding: 3rem;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            margin-bottom: 2rem;
        }

        .success-icon {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #4caf50 0%, #66bb6a 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            animation: scaleIn 0.5s ease-out;
        }

        @keyframes scaleIn {
            0% {
                transform: scale(0);
            }
            50% {
                transform: scale(1.1);
            }
            100% {
                transform: scale(1);
            }
        }

        .success-icon::before {
            content: '✓';
            font-size: 4rem;
            color: white;
            font-weight: bold;
        }

        .success-title {
            font-size: 2rem;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .success-subtitle {
            font-size: 1.1rem;
            color: #666;
            margin-bottom: 1.5rem;
        }

        .order-number {
            display: inline-block;
            background-color: #fff5f5;
            color: #ff6b6b;
            padding: 0.8rem 1.5rem;
            border-radius: 8px;
            font-weight: 700;
            font-size: 1.2rem;
            border: 2px dashed #ff6b6b;
        }

        /* Order Status */
        .status-card {
            background-color: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            margin-bottom: 2rem;
        }

        .status-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #f0f0f0;
        }

        .status-title {
            font-size: 1.3rem;
            color: #333;
            font-weight: 600;
        }

        .estimated-time {
            background-color: #fff5f5;
            color: #ff6b6b;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            font-weight: 600;
        }

        /* Progress Timeline */
        .timeline {
            position: relative;
            padding-left: 3rem;
        }

        .timeline-item {
            position: relative;
            padding-bottom: 2rem;
        }

        .timeline-item:last-child {
            padding-bottom: 0;
        }

        .timeline-item::before {
            content: '';
            position: absolute;
            left: -2.4rem;
            top: 0;
            width: 2px;
            height: 100%;
            background-color: #e0e0e0;
        }

        .timeline-item:last-child::before {
            display: none;
        }

        .timeline-icon {
            position: absolute;
            left: -3rem;
            top: 0;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            background-color: #e0e0e0;
            border: 3px solid white;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .timeline-item.completed .timeline-icon {
            background-color: #4caf50;
            color: white;
        }

        .timeline-item.active .timeline-icon {
            background-color: #ff6b6b;
            color: white;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% {
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            }
            50% {
                box-shadow: 0 2px 15px rgba(255, 107, 107, 0.5);
            }
        }

        .timeline-content h4 {
            font-size: 1.1rem;
            color: #333;
            margin-bottom: 0.3rem;
        }

        .timeline-content p {
            color: #666;
            font-size: 0.9rem;
        }

        /* Order Details */
        .order-details {
            background-color: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            margin-bottom: 2rem;
        }

        .details-header {
            font-size: 1.3rem;
            color: #333;
            font-weight: 600;
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #f0f0f0;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
            padding: 1rem;
            background-color: #fafafa;
            border-radius: 8px;
        }

        .detail-label {
            color: #666;
            font-weight: 500;
        }

        .detail-value {
            color: #333;
            font-weight: 600;
            text-align: right;
        }

        /* Order Items */
        .order-items {
            margin-top: 1.5rem;
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem;
            border-bottom: 1px solid #f0f0f0;
        }

        .order-item:last-child {
            border-bottom: none;
        }

        .item-info {
            flex: 1;
        }

        .item-name {
            font-weight: 600;
            color: #333;
            margin-bottom: 0.3rem;
        }

        .item-qty {
            color: #666;
            font-size: 0.9rem;
        }

        .item-price {
            font-weight: 600;
            color: #333;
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

        /* Total Amount */
        .total-section {
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 2px solid #f0f0f0;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            font-size: 1.3rem;
            font-weight: 700;
            color: #333;
        }

        /* Action Buttons */
        .action-buttons {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            margin-top: 2rem;
        }

        .btn {
            padding: 1rem;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            text-align: center;
            display: block;
        }

        .btn-primary {
            background-color: #ff6b6b;
            color: white;
        }

        .btn-primary:hover {
            background-color: #ff5252;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 107, 107, 0.3);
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

        /* Help Section */
        .help-section {
            background-color: #fff5f5;
            border-radius: 12px;
            padding: 1.5rem;
            text-align: center;
            border-left: 4px solid #ff6b6b;
        }

        .help-section h4 {
            color: #333;
            margin-bottom: 0.5rem;
        }

        .help-section p {
            color: #666;
            margin-bottom: 1rem;
        }

        .help-contact {
            color: #ff6b6b;
            font-weight: 700;
            font-size: 1.1rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .confirmation-container {
                padding: 0 1rem;
                margin: 1rem auto;
            }

            .success-card {
                padding: 2rem 1.5rem;
            }

            .success-title {
                font-size: 1.5rem;
            }

            .status-card,
            .order-details {
                padding: 1.5rem;
            }

            .timeline {
                padding-left: 2.5rem;
            }

            .action-buttons {
                grid-template-columns: 1fr;
            }

            .detail-row {
                flex-direction: column;
                gap: 0.5rem;
            }

            .detail-value {
                text-align: left;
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
    
    
    <% 	Integer orderId = (Integer)session.getAttribute("orderId"); 
    	
    	OrdersDaoImpl orderImpl = new OrdersDaoImpl();
    	Orders order = orderImpl.getOrder(orderId);
    	
    	int restaurantId = order.getRestaurantId();
    	RestaurantDaoImpl restaurantImpl = new RestaurantDaoImpl();
    	Restaurant restaurant = restaurantImpl.getRestaurant(restaurantId);
    
    %>

    <!-- Main Container -->
    <div class="confirmation-container">
        <!-- Success Card -->
        <div class="success-card">
            <div class="success-icon"></div>
            <h1 class="success-title">Order Placed Successfully!</h1>
            <p class="success-subtitle">Thank you for your order. Your food is being prepared.</p>
            <div class="order-number">Order #<%= orderId %></div>
        </div>
        
       

        <!-- Order Status -->
        <div class="status-card">
            <div class="status-header">
                <h2 class="status-title">Order Status</h2>
                <div class="estimated-time">⏱️ Arriving in <%= restaurant.getDeliveryTime() %> mins</div>
            </div>

            <div class="timeline">
                <div class="timeline-item completed">
                    <div class="timeline-icon">✓</div>
                    <div class="timeline-content">
                        <h4>Order Confirmed</h4>
                        <p>Your order has been received and confirmed</p>
                    </div>
                </div>

                <div class="timeline-item active">
                    <div class="timeline-icon">🍳</div>
                    <div class="timeline-content">
                        <h4>Preparing Your Food</h4>
                        <p>The restaurant is preparing your delicious meal</p>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-icon">📦</div>
                    <div class="timeline-content">
                        <h4>Out for Delivery</h4>
                        <p>Your order is on the way to you</p>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-icon">🎉</div>
                    <div class="timeline-content">
                        <h4>Delivered</h4>
                        <p>Enjoy your meal!</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Order Details -->
        <div class="order-details">
            <h3 class="details-header">Order Details</h3>

            <div class="detail-row">
                <span class="detail-label">Restaurant</span>
                <span class="detail-value"><%= restaurant.getRestaurantName() %></span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Delivery Address</span>
                <span class="detail-value"><%= order.getAddress() %></span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Payment Method</span>
                <span class="detail-value"><%= order.getPaymentMethod() %></span>
            </div>
            
            <%  DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH:mm:ss"); %>

            <div class="detail-row">
                <span class="detail-label">Order Date & Time</span>
                <span class="detail-value"><%= order.getDate().toLocalDateTime().toLocalDate().format(DateTimeFormatter.ofPattern("dd MMM yyyy", Locale.ENGLISH)) %> & <%= order.getDate().toLocalDateTime().toLocalTime().format(formatter) %></span>
            </div>
            
    <% OrderItemDaoImpl orderItemImpl =  new OrderItemDaoImpl();
                        		
       List<OrderItem> list = orderItemImpl.getAllOrderItem(orderId);
                   		
    %>        
            

            <!-- Order Items -->
            <div class="order-items">
                <h4 style="margin-bottom: 1rem; color: #333;">Items Ordered</h4>
                
                
     <%
     
     for(OrderItem item : list ){
     
     %>

                <div class="order-item">
                    <div class="item-info">
                        <div>
                       
                            <span class="item-name"><%= item.getItemName() %></span>
                        </div>
                        <div class="item-qty">Quantity: <%= item.getQuantity() %></div>
                    </div>
                    <span class="item-price">₹<%= item.getTotalAmount() %></span>
                </div>

      <%} %>
        
            </div>

            <!-- Total Section -->
            <div class="total-section">
                <div class="total-row">
                    <span>Total Amount Paid</span>
                    <span>₹<%= order.getTotalAmount() %></span>
                </div>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="action-buttons">
            <a href="HomeServlet" class="btn btn-secondary">Order Again</a>
        </div>
        
        <br>

        <!-- Help Section -->
        <div class="help-section">
            <h4>Need Help?</h4>
            <p>If you have any questions about your order, feel free to contact us</p>
            <div class="help-contact">📞 1800-123-4567</div>
        </div>
    </div>

</body>
</html>
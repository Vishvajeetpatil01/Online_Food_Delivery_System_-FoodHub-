<%@page import="com.tap.daoimpl.UserDaoImpl"%>
<%@page import="com.tap.daoimpl.RestaurantDaoImpl, com.tap.model.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - FoodHub</title>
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
    max-width: 1400px;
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

/* Main Container */
.checkout-container {
    max-width: 1400px;
    margin: 2rem auto;
    padding: 0 2rem;
    display: grid;
    grid-template-columns: 1fr 380px;
    gap: 2rem;
}

/* Left Section - Form */
.checkout-form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.section-card {
    background-color: white;
    border-radius: 10px;
    padding: 1.5rem;
    box-shadow: 0 1px 4px rgba(0, 0, 0, 0.08);
}

.section-header {
    display: flex;
    align-items: center;
    gap: 0.7rem;
    margin-bottom: 1.2rem;
    padding-bottom: 0.8rem;
    border-bottom: 1px solid #e8e8e8;
}

.section-icon {
    font-size: 1.3rem;
}

.section-title {
    font-size: 1.2rem;
    color: #333;
    font-weight: 600;
}

/* Horizontal Rule */
hr {
    border: none;
    border-top: 1px solid #e8e8e8;
    margin: 1.2rem 0;
}

/* Address Option */
.address-option {
    padding: 1rem;
    border: 1.5px solid #e0e0e0;
    border-radius: 8px;
    margin-bottom: 0.8rem;
    cursor: pointer;
    transition: all 0.2s;
    position: relative;
    display: block;
}

.address-option:hover {
    border-color: #ff6b6b;
    background-color: #fffafa;
}

.address-option input[type="radio"] {
    position: absolute;
    opacity: 0;
    cursor: pointer;
}

.address-option input[type="radio"]:checked + .address-details {
    color: #333;
}

.address-option:has(input[type="radio"]:checked) {
    border-color: #ff6b6b;
    background-color: #fffafa;
}

.address-option:has(input[type="radio"]:checked)::after {
    content: '✓';
    position: absolute;
    top: 1rem;
    right: 1rem;
    width: 24px;
    height: 24px;
    background-color: #ff6b6b;
    color: white;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    font-size: 0.9rem;
}

.address-details h4 {
    font-size: 1rem;
    color: #333;
    margin-bottom: 0.4rem;
    font-weight: 600;
}

.address-details p {
    color: #666;
    line-height: 1.5;
    margin-bottom: 0.2rem;
    font-size: 0.9rem;
}

/* Address Sections */
#savedAddressSection,
#newAddressSection {
    margin-top: 1rem;
    padding: 1rem;
    background-color: #fafafa;
    border-radius: 8px;
    border: 1px solid #e8e8e8;
}

/* Input Box Styling */
.input-box {
    width: 100%;
    padding: 0.8rem;
    margin-bottom: 0.8rem;
    border: 1.5px solid #e0e0e0;
    border-radius: 6px;
    font-size: 0.95rem;
    font-family: inherit;
    outline: none;
    transition: border-color 0.2s;
}

.input-box:focus {
    border-color: #ff6b6b;
    background-color: #fffafa;
}

.input-box::placeholder {
    color: #999;
}

textarea.input-box {
    min-height: 80px;
    resize: vertical;
}

/* Payment Select Dropdown */
select#paymentMethod {
    width: 100%;
    padding: 1rem;
    border: 1.5px solid #e0e0e0;
    border-radius: 8px;
    font-size: 1rem;
    font-family: inherit;
    color: #333;
    background-color: white;
    cursor: pointer;
    outline: none;
    transition: all 0.2s;
}

select#paymentMethod:hover {
    border-color: #ff6b6b;
    background-color: #fffafa;
}

select#paymentMethod:focus {
    border-color: #ff6b6b;
    background-color: #fffafa;
}

select#paymentMethod option {
    padding: 0.8rem;
}

/* Order Summary - Right Side */
.order-summary {
    background-color: white;
    border-radius: 10px;
    padding: 1.5rem;
    box-shadow: 0 1px 4px rgba(0, 0, 0, 0.08);
    height: fit-content;
    position: sticky;
    top: 100px;
}

.summary-title {
    font-size: 1.3rem;
    margin-bottom: 1.2rem;
    color: #333;
    font-weight: 600;
}

.order-items {
    max-height: 280px;
    overflow-y: auto;
    margin: 1.2rem 0;
    padding-right: 0.5rem;
}

.order-items::-webkit-scrollbar {
    width: 5px;
}

.order-items::-webkit-scrollbar-thumb {
    background-color: #ddd;
    border-radius: 3px;
}

.order-item {
    display: flex;
    justify-content: space-between;
    align-items: start;
    padding: 0.8rem 0;
    border-bottom: 1px solid #f0f0f0;
}

.order-item:last-child {
    border-bottom: none;
}

.item-info {
    flex: 1;
    display: flex;
    flex-direction: column;
    gap: 0.25rem;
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
    flex-shrink: 0;
    margin-left: 1rem;
    font-size: 0.95rem;
}

/* Bill Details */
.bill-details {
    border-top: 1px solid #e8e8e8;
    padding-top: 1rem;
    margin-top: 1rem;
}

.bill-row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 0.7rem;
    color: #666;
    font-size: 0.9rem;
}

.bill-row.total {
    font-size: 1.2rem;
    font-weight: 700;
    color: #333;
    padding-top: 1rem;
    border-top: 1px solid #e8e8e8;
    margin-top: 1rem;
}

/* Hidden Inputs */
input[type="hidden"] {
    display: none;
}

/* Place Order Button */
.place-order-btn {
    width: 100%;
    padding: 1rem;
    background-color: #ff6b6b;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 1rem;
    font-weight: 700;
    cursor: pointer;
    transition: all 0.3s;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    margin-top: 1.2rem;
}

.place-order-btn:hover {
    background-color: #ff5252;
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(255, 107, 107, 0.3);
}

.place-order-btn:active {
    transform: translateY(0);
}

/* Secure Payment */
.secure-payment {
    text-align: center;
    color: #666;
    font-size: 0.85rem;
    margin-top: 1rem;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 0.5rem;
    grid-column: 1 / -1;
}

/* Responsive Design */
@media (max-width: 1024px) {
    .checkout-container {
        grid-template-columns: 1fr;
    }

    .order-summary {
        position: static;
    }

    .secure-payment {
        grid-column: 1;
    }
}

@media (max-width: 768px) {
    .checkout-container {
        padding: 0 1rem;
        margin: 1rem auto;
    }

    .section-card {
        padding: 1.2rem;
    }

    .address-option {
        padding: 0.9rem;
    }

    .section-title {
        font-size: 1.1rem;
    }

    .order-summary {
        padding: 1.2rem;
    }

    #savedAddressSection,
    #newAddressSection {
        margin-left: 0;
        padding: 0.8rem;
    }

    .input-box {
        padding: 0.7rem;
    }

    select#paymentMethod {
        padding: 0.9rem;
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
        <a href = "HomeServlet"><div class="logo">🍔 FoodHub</div></a>
    </div>
</nav>

<div class="checkout-container">

    <form id="checkoutForm" action="CheckoutServlet" method="post" class="checkout-form">

        <!-- -------------------- DELIVERY ADDRESS SECTION -------------------- -->
        <div class="section-card">
            <div class="section-header">
                <span class="section-icon">📍</span>
                <h2 class="section-title">Delivery Address</h2>
            </div>
            
     <%
     Integer userId = (Integer)session.getAttribute("userId");
     
     User user = null;
     
     if(userId != null){
    	 UserDaoImpl userImpl = new UserDaoImpl();
         user = userImpl.getUser(userId);
     }
    
     %>    
        

           <% if(userId != null) {%>
           
            <!-- Option 1: Saved Address -->
            <label class="address-option">
                <input type="radio" name="addressType" value="saved" required onclick="toggleAddress()">
                <div class="address-details"><h4>Use Saved Address</h4></div>
            </label>

            <!-- Saved Address List -->
            <div id="savedAddressSection" style="display:none; margin-left:20px;">

              
                    <label class="address-option">
                        <input type="radio" name="addressId" value="addressId">
                        <div class="address-details">
                            <h4>address</h4>
                            <p><%= user.getAddress() %></p>
                        </div>
                    </label>
       
            </div>
            
            <hr>

            <!-- Option 2: New Address -->
            <label class="address-option">
                <input type="radio" name="addressType" value="new" onclick="toggleAddress()">
                <div class="address-details"><h4>Enter New Address</h4></div>
            </label>

            <!-- New Address Form -->
            <div id="newAddressSection" style="display:none; margin-left:20px;">

                <input type="text" name="newName" placeholder="Name" class="input-box">
                <input type="text" name="newMobile" placeholder="Mobile Number" class="input-box">
                <textarea name="newFullAddress" placeholder="Full Address" class="input-box"></textarea>

            </div>
            
            <%} else{ %>
            
            
             <!-- Option 1: Saved Address if not logged in -->
            <label class="address-option">
                <input type="radio" name="addressType" value="saved" required onclick="toggleAddress()">
                <div class="address-details"><h4>Use Saved Address</h4></div>
            </label>

            <!-- Saved Address List -->
            <div id="savedAddressSection" style="display:none; margin-left:20px;">

              
                    <label class="address-option">
                        <input type="radio" name="addressId" value="addressId">
                        <div class="address-details">
                            <h4>For Saved Address</h4>
                            <p>Please first Login and then try...</p>
                        </div>
                    </label>
       
            </div>
            
            <hr>

            <!-- Option 2: New Address not logged in -->
            <label class="address-option">
                <input type="radio" name="addressType" value="new" onclick="toggleAddress()">
                <div class="address-details"><h4>Enter New Address</h4></div>
            </label>

            <!-- New Address Form -->
            <div id="newAddressSection" style="display:none; margin-left:20px;">

                <input type="text" name="newName" placeholder="Name" class="input-box">
                <input type="text" name="newMobile" placeholder="Mobile Number" class="input-box">
                <textarea name="newFullAddress" placeholder="Full Address" class="input-box"></textarea>

            </div>
            

            <%} %>
        </div>

        <!-- -------------------- PAYMENT SECTION -------------------- -->
        <div class="section-card">
            <div class="section-header">
                <span class="section-icon">💳</span>
                <h2 class="section-title">Payment Method</h2>
            </div>

            <select name="paymentMethod" id="paymentMethod" required>
                <option value="Credit Card">Credit Card</option>
                <option value="Debit Card">Debit Card</option>
                <option value="UPI">UPI</option>
                <option value="Cash On Delivery">Cash on Delivery</option>
            </select>
        </div>


        <!-- -------------------- ORDER SUMMARY SECTION -------------------- -->
        <%
            RestaurantDaoImpl impl = new RestaurantDaoImpl();
            Restaurant restaurant = impl.getRestaurant((Integer)session.getAttribute("oldRestaurantId"));
        %>

        <div class="order-summary">
            <h2 class="summary-title">Order Summary</h2>

            <div style="background:#fff5f5; padding:1rem; border-left:4px solid #ff6b6b;">
                <p><b><%= restaurant.getRestaurantName() %></b></p>
                <p>⏱️ Delivery in <%= restaurant.getDeliveryTime() %></p>
            </div>

            <div class="order-items">
                <%
                    Cart cart = (Cart)session.getAttribute("cart");
                    for(CartItem item: cart.getItems().values()) {
                %>
                    <div class="order-item">
                        <div class="item-info">
                            <span class="item-name"><%= item.getName() %></span>
                            <span class="item-qty">Qty: <%= item.getQuantity() %></span>
                        </div>
                        <span class="item-price">₹ <%= item.getPrice() %></span>
                    </div>
                <% } %>
            </div>

            <!-- BILL DETAILS -->
            <div class="bill-details">
                <div class="bill-row"><span>Item Total</span> <span><%= request.getParameter("itemTotal") %></span></div>
                <div class="bill-row"><span>Delivery Fee</span> <span>₹<%= request.getParameter("deliveryFee") %></span></div>
                <div class="bill-row"><span>Platform Fee</span> <span>₹<%= request.getParameter("platformFee") %></span></div>
                <div class="bill-row"><span>GST (5%)</span> <span>₹<%= request.getParameter("gst") %></span></div>
                <div class="bill-row" style="color:green;">
                    <span>Discount</span>
                    <span>- ₹<%= request.getParameter("discount") %></span>
                </div>

                <div class="bill-row total">
                    <span>Total Amount</span>
                    <span>₹<%= request.getParameter("totalAmount") %></span>
                </div>
            </div>

            <!-- Hidden Inputs -->
            <input type="hidden" name="itemTotal" value="<%= request.getParameter("itemTotal") %>">
            <input type="hidden" name="deliveryFee" value="<%= request.getParameter("deliveryFee") %>">
            <input type="hidden" name="platformFee" value="<%= request.getParameter("platformFee") %>">
            <input type="hidden" name="gst" value="<%= request.getParameter("gst") %>">
            <input type="hidden" name="discount" value="<%= request.getParameter("discount") %>">
            <input type="hidden" name="totalAmount" value="<%= request.getParameter("totalAmount") %>">

            <button type="submit" class="place-order-btn">Place Order</button>

        </div>
    </form>

    <div class="secure-payment">🔒 Secure & Safe Payment</div>
</div>

<!-- -------------------- JS TOGGLE -------------------- -->
<script>
function toggleAddress() {
    let saved = document.querySelector("input[value='saved']").checked;
    let newAddress = document.querySelector("input[value='new']").checked;

    document.getElementById("savedAddressSection").style.display = saved ? "block" : "none";
    document.getElementById("newAddressSection").style.display = newAddress ? "block" : "none";
}
</script>

</body>

</html>
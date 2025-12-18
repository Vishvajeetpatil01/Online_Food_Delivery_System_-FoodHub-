package com.tap.servlet;

import java.io.IOException;
import java.sql.Timestamp;

import com.tap.daoimpl.OrderItemDaoImpl;
import com.tap.daoimpl.OrdersDaoImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.OrderItem;
import com.tap.model.Orders;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		HttpSession session = req.getSession();
		Cart cart = (Cart)session.getAttribute("cart");
		
		
		Integer user = (Integer)session.getAttribute("userId");
		
		if(user == null) {
				RequestDispatcher rd1 = req.getRequestDispatcher("login.html");
				rd1.forward(req, resp);
		}
		
//		if login page is ready then add (user != null) in following if block		
		
		if(cart != null && user != null  && !cart.getItems().isEmpty()) {
			// Extract form data
			
			String paymentMethod = req.getParameter("paymentMethod");
			
			String address = req.getParameter("newFullAddress");
		
			double totalAmount = Double.parseDouble(req.getParameter("totalAmount"));
			double itemTotal = Double.parseDouble(req.getParameter("itemTotal"));
			double deliveryFee = Double.parseDouble(req.getParameter("deliveryFee"));
			double platformFee = Double.parseDouble(req.getParameter("platformFee"));
			double gst = Double.parseDouble(req.getParameter("gst"));
			double discount = Double.parseDouble(req.getParameter("discount"));
			
			
			// Create Order Object
			
			Orders order = new Orders();
			order.setDate(new Timestamp(System.currentTimeMillis()));
			order.setRestaurantId((Integer)session.getAttribute("oldRestaurantId"));
			order.setUserId(user);
			order.setTotalAmount(totalAmount);
			order.setPaymentMethod(paymentMethod);
			order.setAddress(address);
			order.setStatus("Pending");
			order.setItemTotal(itemTotal);
			order.setDeliveryFee(deliveryFee);
			order.setPlatformFee(platformFee);
			order.setGst(gst);
			order.setDiscount(discount);
			
			
			
			OrdersDaoImpl ordersDaoImpl = new OrdersDaoImpl();
			
			int orderId = ordersDaoImpl.addOrder(order);
			session.setAttribute("orderId", orderId);
			
			for(CartItem item: cart.getItems().values()) {
			
				int menuId = item.getItemId();
				String itemName = item.getName();
				int quantity = item.getQuantity();
				
				
//				Calculation of price
				double price = item.getPrice();
				double totalPrice = quantity*price;
				
				OrderItem orderItem = new OrderItem(orderId, itemName, menuId, totalPrice, quantity);
				
				 OrderItemDaoImpl orderI;
				 try {
					 orderI = new OrderItemDaoImpl();
					 orderI.addOrderItem(orderItem);
				 }
				 catch(Exception e) {
					 e.printStackTrace();
				 }
				
			}
			
			session.removeAttribute("cart");
			session.setAttribute("order", order);
			
			resp.sendRedirect("Order_Confirmation.jsp");
			
		}
		
		else {
			resp.sendRedirect("cart.jsp");
		}
		
		
	}
}

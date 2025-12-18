package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.OrderItemDaoImpl;
import com.tap.daoimpl.OrdersDaoImpl;
import com.tap.model.Orders;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CancelOrder")
public class CancelOrderServlet extends HttpServlet
{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

			
			int orderId = Integer.parseInt(req.getParameter("orderId"));
			
	        OrdersDaoImpl orderImpl =  new OrdersDaoImpl();
	        
	        Orders order = orderImpl.getOrder(orderId);
	        order.setOrderId(orderId);
	        System.out.println(order);
	        
	        order.setStatus("Order Cancelled");
	        System.out.println(order);
	        
	        orderImpl.updateOrder(order);
	        
	        System.out.println(order);
	        RequestDispatcher rd = req.getRequestDispatcher("MyOrders.jsp");
	        rd.forward(req, resp);
	        
	
	}
	
}

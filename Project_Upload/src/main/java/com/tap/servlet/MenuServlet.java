package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.MenuDaoImpl;
import com.tap.daoimpl.RestaurantDaoImpl;
import com.tap.model.Menu;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet
{
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
		
//		set restaurantID session for use anywhere
		HttpSession session = req.getSession();
		session.setAttribute("restaurantId", restaurantId);
		
		System.out.println(restaurantId);
		
		
		
		
		
//		For Restaurant Information Display
		
		RestaurantDaoImpl resImpl = new RestaurantDaoImpl();
		
		Restaurant restaurant = resImpl.getRestaurant(restaurantId);
		
		req.setAttribute("restaurant", restaurant);

		
		
		
//		For menu Display
		MenuDaoImpl impl = new MenuDaoImpl();
		
		List<Menu> allMenuByRestaurantId = impl.getAllMenuByRestaurantId(restaurantId);
		
		req.setAttribute("allMenuByRestaurantId", allMenuByRestaurantId);
		
		
		
		
		
		RequestDispatcher rd = req.getRequestDispatcher("menu.jsp");
		
		rd.forward(req, resp);
		
		
	
		
		
	}
}

package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.RestaurantDaoImpl;
import com.tap.model.Restaurant;
import com.tap.dao.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/HomeServlet")
public class HomeServlet extends HttpServlet
{

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		try {
		
		RestaurantDao impl = new RestaurantDaoImpl();
		
		List<Restaurant> allRestaurants = impl.getAllRestaurant();
		
		for (Restaurant restaurant : allRestaurants) {
			System.out.println(restaurant.getRestaurantName());
		}
		req.setAttribute("allRestaurant", allRestaurants);
		
		RequestDispatcher rd = req.getRequestDispatcher("Home.jsp");
		rd.forward(req, resp);
		
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
	}
}

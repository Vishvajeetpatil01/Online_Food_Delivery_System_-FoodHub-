package com.tap.login;

import java.io.IOException;
import java.io.PrintWriter;

import com.tap.daoimpl.UserDaoImpl;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet	extends HttpServlet {

	
//	count for login attempts
	int count =3;
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {


		String username = req.getParameter("username");
		String newPassword = req.getParameter("password");

		
		
		
//		get original Password from Database	
		UserDaoImpl impl = new UserDaoImpl();
		String oldPassword = impl.getUserPassword(username);
				
		
		PrintWriter out = resp.getWriter();
		
//		set content for display index file like response	
		resp.setContentType("text/html");// important for show html content
		
		if(oldPassword.equals(newPassword)) {
			
			int userId = impl.getUserId(username);
//			set Session attribute for user Id 
			HttpSession session = req.getSession();
			session.setAttribute("userId", userId);
			
			RequestDispatcher rd = req.getRequestDispatcher("HomeServlet");
			rd.forward(req, resp);
		}
		else if(count > 0)
		{
			out.println("Your "+count+ " Attempts left...");
			RequestDispatcher rd = req.getRequestDispatcher("login.html");// rd for show html file 
			rd.include(req, resp);
			count--;
		}
		else {
			out.println("Attempts Over contact Admin....");
		}
		
	}
	
	
	
}

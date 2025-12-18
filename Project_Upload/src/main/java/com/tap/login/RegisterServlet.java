package com.tap.login;

import java.io.IOException;

import com.tap.daoimpl.UserDaoImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet
{
	
		@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			
			// Getting form data
	        String username = req.getParameter("username");
	        String email = req.getParameter("email");
	        String password = req.getParameter("password");
	        String confirmPassword = req.getParameter("confirmPassword");
	        String address = req.getParameter("address");
	        String role = req.getParameter("role");

	        UserDaoImpl userDao = new UserDaoImpl();

	        try {
	            // 1️⃣ Check if email already exists
	            if (userDao.checkEmailExists(email)) {
	                req.setAttribute("errorMsg", "Email already registered!");
	                req.getRequestDispatcher("register.jsp").forward(req, resp);
	                return;
	            }

	            // 2️⃣ Check password match
	            if (!password.equals(confirmPassword)) {
	                req.setAttribute("errorMsg", "Passwords do not match!");
	                req.getRequestDispatcher("register.jsp").forward(req, resp);
	                return;
	            }

	      
	            // 4️⃣ Create User object
	            User user = new User();
	            user.setUsername(username);
	            user.setEmail(email);
	            user.setPassword(confirmPassword);
	            user.setAddress(address);
	            user.setRole(role);

	            // 5️⃣ Save user
	            boolean saved = userDao.addUser(user);
	            

	            if (saved) {
	                resp.sendRedirect("login.html?success=registered");
	            } else {
	                req.setAttribute("errorMsg", "Something went wrong! Try again.");
	                req.getRequestDispatcher("register.jsp").forward(req, resp);
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	            req.setAttribute("errorMsg", "Server Error!");
	            req.getRequestDispatcher("register.jsp").forward(req, resp);
	        }
	    }

			
}
		


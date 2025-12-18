package com.tap.login;

import java.io.IOException;

import com.tap.daoimpl.UserDaoImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/CheckEmailServlet")
public class CheckEmailServlet extends HttpServlet
{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		String email = req.getParameter("email");

        UserDaoImpl dao = new UserDaoImpl();
        boolean exists = dao.checkEmailExists(email);

        if (exists) {
            resp.getWriter().write("exists");
        } else {
            resp.getWriter().write("ok");
        }
		
	}
}

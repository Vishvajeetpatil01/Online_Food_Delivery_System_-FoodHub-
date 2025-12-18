package com.tap.run;

import com.tap.daoimpl.UserDaoImpl;
import com.tap.model.User;

public class Launch {

	public static void main(String[] args) {
		UserDaoImpl impl = new UserDaoImpl();
		
		User user = impl.getUser(2);
		
		System.out.println(user.getUsername());
	}

}

package com.tap.dao;

import java.util.List;
import com.tap.model.User;

// interface for POJO class of user
public interface UserDao {
	
	User getUser(int userId);
	String getUserPassword(String email);
	int getUserId(String email);
	boolean addUser(User user);
	void updateUser(User user);
	void deleteUser(int userId);
	List<User> getAllUser();
}

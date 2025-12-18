package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.UserDao;
import com.tap.model.User;
import com.tap.util.DBConnection;

public class UserDaoImpl implements UserDao {

	private static final String INSERT_USER = "INSERT into user (userId, username, password, email, address, role, createdDate, lastloginDate)"
			+ "values(?,?,?,?,?,?,?,?)";

	private static final String UPDATE_USER = "UPDATE user SET username = ?, password = ?, email = ?, address = ? WHERE userId = ?";

	private static final String GET_USER = "SELECT * from user WHERE userId = ?";

	private static final String DELETE_USER = "DELETE from user WHERE userId = ? ";
	
	private static final String ALL_USER = "SELECT * from user";
	
	private static final String GET_USER_PASSWORD = "SELECT password from user WHERE email = ?";
	
	private static final String GET_USER_ID = "SELECT userId from user WHERE email = ?";

	// Get user Information
	@Override
	public User getUser(int userId) {

		User user = null;

		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_USER);){

			pstmt.setInt(1, userId);

			ResultSet res = pstmt.executeQuery();

			while(res.next()) {
				String name =res.getString("username");
				String password = res.getString("password");
				String email = res.getString("email");
				String address = res.getString("address");
				String role = res.getString("role");
				Timestamp cdate = res.getTimestamp("createdDate");
				Timestamp ldate = res.getTimestamp("lastLoginDate");


				user = new User(userId, name, password, email, address, role, cdate, ldate);

			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return user;

	}


	// Inserting new User 
	@Override
	public boolean addUser(User user) {
		boolean saved = false;
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(INSERT_USER);){

			pstmt.setInt(1, user.getUserId());
			pstmt.setString(2, user.getUsername());
			pstmt.setString(3, user.getPassword());
			pstmt.setString(4, user.getEmail());
			pstmt.setString(5, user.getAddress());
			pstmt.setString(6, user.getRole());
			pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(8, new Timestamp(System.currentTimeMillis()));

			int res = pstmt.executeUpdate();
			
			if (res==1) {
				saved = true;
			}

			System.out.println(res);

		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return saved;
	}

	
	
	
// Update user information
	@Override
	public void updateUser(User user) {
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(UPDATE_USER);){

			pstmt.setString(1, user.getUsername());
			pstmt.setString(2, user.getPassword());
			pstmt.setString(3, user.getEmail());
			pstmt.setString(4, user.getAddress());
			pstmt.setInt(5, user.getUserId());

			int res = pstmt.executeUpdate();

			System.out.println("Updated : " + res); 


		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	
	
// Delete user from table
	@Override
	public void deleteUser(int userId) {
		
		try(Connection connection = (Connection) DBConnection.getConnection();
			PreparedStatement pstmt = connection.prepareStatement(DELETE_USER);){
			
			pstmt.setInt(1, userId);
			
			int res = pstmt.executeUpdate();
			
			System.out.println("Deleted : "+res);
			
		}catch(Exception e) {
			e.printStackTrace();
		}
	}

	
// get all user
	@Override
	public List<User> getAllUser() {
	
		ArrayList<User> list = new ArrayList<User>();
		
		try(Connection connection = (Connection) DBConnection.getConnection();
		PreparedStatement statement = connection.prepareStatement(ALL_USER);){
		
			ResultSet res = statement.executeQuery();
			
			while(res.next()) {
				int id = res.getInt("userId");
				String name = res.getString("username");
				String password = res.getString("username");
				String email = res.getString("username");
				String address = res.getString("username");
				String role = res.getString("username");
				Timestamp cdate = res.getTimestamp("createdDate");
				Timestamp ldate = res.getTimestamp("lastLoginDate");
				
				User user = new User(id, name, password, email, address, role, cdate, ldate);
				
				list.add(user);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	
	
	
	
	
	public boolean checkEmailExists(String email) {
	    boolean status = false;
	    try {
	        Connection con = DBConnection.getConnection();
	        String sql = "SELECT * FROM user WHERE email=?";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setString(1, email);

	        ResultSet rs = ps.executeQuery();
	        status = rs.next(); // true if email found

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return status;
	}


	@Override
	public String getUserPassword(String email) {
		String password = null;
		
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement statement = connection.prepareStatement(GET_USER_PASSWORD);){
			
			statement.setString(1, email);
			
			ResultSet res = statement.executeQuery();
			
			while(res.next()) {
				 password = res.getString("password");
			}
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return password;
	}


	@Override
	public int getUserId(String email) {
		int userId = 0;
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement statement = connection.prepareStatement(GET_USER_ID);){
			
			
			statement.setString(1, email);
			
			ResultSet res = statement.executeQuery();
			
			while(res.next()) {
				 userId = res.getInt("userId");
			}
				
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return userId;
	}
		
}


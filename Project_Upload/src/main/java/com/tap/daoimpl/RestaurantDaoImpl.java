package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.RestaurantDao;
import com.tap.model.Restaurant;
import com.tap.util.DBConnection;

public class RestaurantDaoImpl implements RestaurantDao {
	
	private static final String GET_RESTAURANT = "SELECT * from restaurant WHERE restaurantId = ?";
	
	private static final String INSERT_RESTAURANT = "INSERT into restaurant(restaurantId, restaurantName, address, rating, cuisine, deliveryTime, isActive, imageURL, userId)"
			+ "values(?,?,?,?,?,?,?,?,?)";
	
	private static final String UPDATE_RESTAURANT = "UPDATE restaurant SET restaurantName = ?, address = ?, rating = ?, cuisine = ?, deliveryTime = ?, isActive = ?, imageURL = ?, userId = ? WHERE restaurantId = ?";

	private static final String DELETE_RESTAURANT = "DELETE from restaurant WHERE restaurantId = ?";
	
	private static final String GET_ALL_RESTAURANT = "SELECT * from restaurant";
	
	@Override
	public Restaurant getRestaurant(int restaurantId) {
		Restaurant restaurant = null;
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_RESTAURANT);){
			
			pstmt.setInt(1, restaurantId);
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()) {
				String restaurantName = res.getString("restaurantName");
				String address = res.getString("address");
				double rating = res.getDouble("rating");
				String cuisine = res.getString("cuisine");
				String deliveryTime = res.getString("deliveryTime");
				String isActive = res.getString("isActive");
				String imageURL = res.getString("imageURL");
				int admin_userId = res.getInt("userId");
				String description = res.getString("description");
				
				restaurant = new Restaurant(restaurantName, address, rating, cuisine, deliveryTime, isActive, imageURL, admin_userId, description);
				
			}
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return restaurant;
	}
	
	
//	Add new Restaurant
	
	@Override
	public void addRestaurant(Restaurant restaurant) {
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(INSERT_RESTAURANT)){
			
			pstmt.setInt(1, restaurant.getRestaurantId());
			pstmt.setString(2, restaurant.getRestaurantName());
			pstmt.setString(3, restaurant.getAddress());
			pstmt.setDouble(4, restaurant.getRating());
			pstmt.setString(5, restaurant.getCuisine());
			pstmt.setString(6, restaurant.getDeliveryTime());
			pstmt.setString(7, restaurant.getIsActive());
			pstmt.setString(8, restaurant.getImageURL());
			pstmt.setInt(9, restaurant.getAdmin_userId());
			
			int res = pstmt.executeUpdate();
			
			System.out.println("Inserted "+ res);
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}
	
//	Update Restaurant Information

	@Override
	public void updateRestaurant(Restaurant restaurant) {
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(UPDATE_RESTAURANT);){
			
			pstmt.setString(1, restaurant.getRestaurantName());
			pstmt.setString(2, restaurant.getAddress());
			pstmt.setDouble(3, restaurant.getRating());
			pstmt.setString(4, restaurant.getCuisine());
			pstmt.setString(5, restaurant.getDeliveryTime());
			pstmt.setString(6, restaurant.getIsActive());
			pstmt.setString(7, restaurant.getImageURL());
			pstmt.setInt(8, restaurant.getAdmin_userId());
			
			pstmt.setInt(9, restaurant.getRestaurantId());
			
			int res = pstmt.executeUpdate();
			
			System.out.println("Updated " + res);
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}
	
//	Delete Restaurant by Id

	@Override
	public void deleteRestaurant(int restaurantId) {
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(DELETE_RESTAURANT);){
			
			pstmt.setInt(1, restaurantId);
			
			int res = pstmt.executeUpdate();
			
			System.out.println("DELETED "+res);
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

//	get all Restaurants	

	@Override
	public List<Restaurant> getAllRestaurant() {
		ArrayList<Restaurant> list = new ArrayList<Restaurant>();
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_ALL_RESTAURANT);){
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()) {
				int restaurantId = res.getInt("restaurantId");
				String restaurantName = res.getString("restaurantName");
				String address = res.getString("address");
				Double rating = res.getDouble("rating");
				String cuisine = res.getString("cuisine");
				String deliveryTime = res.getString("deliveryTime");
				String isActive = res.getString("isActive");
				String imageURL = res.getString("imageURL");
				int userId = res.getInt("userId");
				String description = res.getString("description");
				
				Restaurant restaurant = new Restaurant(restaurantId, restaurantName, address, rating, cuisine, deliveryTime, isActive, imageURL, userId, description);
				
				list.add(restaurant);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}

}

package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.OrdersDao;
import com.tap.model.Orders;
import com.tap.util.DBConnection;

public class OrdersDaoImpl implements OrdersDao
{
	
	private static final String INSERT_ORDER = "INSERT into orders (date, restaurantId, userId, totalAmount, paymentMethod, address, status, itemTotal, deliveryFee, platformFee, gst, discount)"
			+ "values(?,?,?,?,?,?,?,?,?,?,?,?)";

	private static final String UPDATE_ORDER = "UPDATE orders SET date = ?, restaurantId = ?, userId = ?, totalAmount = ?, paymentMethod = ?, address = ?, status = ?, itemTotal = ? , deliveryFee = ? , platformFee = ?, gst= ? , discount = ? WHERE orderId = ?";

	private static final String GET_ORDER = "SELECT * from orders WHERE orderId = ?";

	private static final String DELETE_ORDER = "DELETE from orders WHERE orderId = ? ";
	
	private static final String ALL_ORDERS = "SELECT * from orders";
	
	private static final String ALL_ORDERS_BY_ID = "SELECT * from orders WHERE userId = ?";
	
	

	@Override
	public Orders getOrder(int orderId) {
		Orders order = null;
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_ORDER);){
			
			pstmt.setInt(1, orderId);
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()) {
				Timestamp date = res.getTimestamp("date");
				int restaurantId = res.getInt("restaurantId");
				int userId = res.getInt("userId");
				double totalAmount = res.getDouble("totalAmount");
				String paymentMethod = res.getString("paymentMethod");
				String address = res.getString("address");
				String status = res.getString("status");
				double itemTotal = res.getDouble("itemTotal");
				double deliveryFee = res.getDouble("deliveryFee");
				double platformFee = res.getDouble("platformFee");
				double gst = res.getDouble("gst");
				double discount = res.getDouble("discount");
				
				order = new Orders(date, restaurantId, userId, totalAmount, paymentMethod, address, status, itemTotal, deliveryFee, platformFee, gst, discount);
				
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return order;
	}

	@Override
	public int addOrder(Orders order) {
		
		int orderId = 0;

	    try (Connection connection = DBConnection.getConnection();
	         PreparedStatement pstmt = connection.prepareStatement(INSERT_ORDER, Statement.RETURN_GENERATED_KEYS)) {

	        pstmt.setTimestamp(1, order.getDate());
	        pstmt.setInt(2, order.getRestaurantId());
	        pstmt.setInt(3, order.getUserId());
	        pstmt.setDouble(4, order.getTotalAmount());
	        pstmt.setString(5, order.getPaymentMethod());
	        pstmt.setString(6, order.getAddress());
	        pstmt.setString(7, order.getStatus());
	        pstmt.setDouble(8, order.getItemTotal());
	        pstmt.setDouble(9, order.getDeliveryFee());
	        pstmt.setDouble(10, order.getPlatformFee());
	        pstmt.setDouble(11, order.getGst());
	        pstmt.setDouble(12, order.getDiscount());

	        int affectedRows = pstmt.executeUpdate();
	        if (affectedRows == 0) {
	            throw new SQLException("Creating Order Failed, no rows affected");
	        }

	        ResultSet ids = pstmt.getGeneratedKeys();
	        if (ids.next()) {
	            orderId = ids.getInt(1);   // ✅ FIXED
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return orderId;
		
	}

	@Override
	public void updateOrder(Orders order) {
		
		try(Connection connection = DBConnection.getConnection();
					PreparedStatement pstmt = connection.prepareStatement(UPDATE_ORDER);){
			
			pstmt.setTimestamp(1, order.getDate());
			pstmt.setInt(2, order.getRestaurantId());
			pstmt.setInt(3, order.getUserId());
			pstmt.setDouble(4, order.getTotalAmount());
			pstmt.setString(5, order.getPaymentMethod());
			pstmt.setString(6, order.getAddress());
			pstmt.setString(7, order.getStatus());
			pstmt.setDouble(8, order.getItemTotal());
			pstmt.setDouble(9, order.getDeliveryFee());
			pstmt.setDouble(10, order.getPlatformFee());
			pstmt.setDouble(11, order.getGst());
			pstmt.setDouble(12, order.getDiscount());
			
			pstmt.setInt(13, order.getOrderId());
			
			int res = pstmt.executeUpdate();
			
			System.out.println("Updated "+res);
			
				
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

	@Override
	public void deleteOrder(int orderId) {
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(DELETE_ORDER);){
			
			pstmt.setInt(1, orderId);
			
			int res = pstmt.executeUpdate();
			
			System.out.println("Deleted " + res);
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}
	
	@Override
	public List<Orders> getAllOrders() {
		
		ArrayList<Orders> list = new ArrayList<Orders>();
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(ALL_ORDERS);){
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()) {
				int orderId = res.getInt("orderId");
				Timestamp date = res.getTimestamp("date");
				int restaurantId = res.getInt("restaurantId");
				int userId = res.getInt("userId");
				double totalAmount = res.getDouble("totalAmount");
				String paymentMethod = res.getString("paymentMethod");
				String address = res.getString("address");
				String status = res.getString("status");
				double itemTotal = res.getDouble("itemTotal");
				double deliveryFee = res.getDouble("deliveryFee");
				double platformFee = res.getDouble("platformFee");
				double gst = res.getDouble("gst");
				double discount = res.getDouble("discount");
				
				Orders order = new Orders(orderId, date, restaurantId, userId, totalAmount, paymentMethod, address, status, itemTotal, deliveryFee, platformFee, gst, discount);
				
				list.add(order);
			}
			
			return list;
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		
		return null;
	}
	

	public List<Orders> getAllOrdersByUser(int userId) {

		ArrayList<Orders> list = new ArrayList<Orders>();

		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(ALL_ORDERS_BY_ID);){
			
			pstmt.setInt(1, userId);
			
			ResultSet res = pstmt.executeQuery();

			while(res.next()) {
				int orderId = res.getInt("orderId");
				Timestamp date = res.getTimestamp("date");
				int restaurantId = res.getInt("restaurantId");
				double totalAmount = res.getDouble("totalAmount");
				String paymentMethod = res.getString("paymentMethod");
				String address = res.getString("address");
				String status = res.getString("status");
				double itemTotal = res.getDouble("itemTotal");
				double deliveryFee = res.getDouble("deliveryFee");
				double platformFee = res.getDouble("platformFee");
				double gst = res.getDouble("gst");
				double discount = res.getDouble("discount");

				Orders order = new Orders(orderId, date, restaurantId, totalAmount, paymentMethod, address, status, itemTotal, deliveryFee, platformFee, gst, discount);

				list.add(order);
			}
			
			return list;

		} catch (SQLException e) {
			e.printStackTrace();
		}


		return null;
	}

}


			
			
			

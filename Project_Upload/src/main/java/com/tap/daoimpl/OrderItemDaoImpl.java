package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.OrderItemDao;
import com.tap.model.OrderItem;
import com.tap.util.DBConnection;

public class OrderItemDaoImpl implements OrderItemDao
{
	
	private static final String GET_ORDER_ITEM = "SELECT * from orderitem WHERE orderItemId = ? ";
	
	private static final String INSERT_ORDER_ITEM = "INSERT into orderItem (orderId, itemName, menuId, totalAmount, quantity)"
			+ "values(?,?,?,?,?)";
	
	private static final String UPDATE_ORDER_ITEM = "UPDATE orderitem SET orderId = ?, itemName = ?, menuId =?, totalAmount =?, quantity = ? WHERE orderItemId = ?";

	private static final String DELETE_ORDER_ITEM = "DELETE from orderitem WHERE orderItemId = ?";
	
	private static final String GET_ALL_ORDER_ITEM = "SELECT * from orderitem WHERE orderId = ?";
	
	
	@Override
	public OrderItem getOrderItem(int orderItemId) {
		OrderItem item = null;
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_ORDER_ITEM);){
			
			pstmt.setInt(1, orderItemId);
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()) {
				int orderId = res.getInt("orderId");
				String itemName = res.getString("itemName");
				int menuId = res.getInt("menuId");
				double totalAmount = res.getInt("totalAmount");
				int quantity = res.getInt("quantity");
				
				item = new OrderItem(orderId, itemName, menuId, totalAmount, quantity);
				
			}
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return item;
	}
	
	

	@Override
	public void addOrderItem(OrderItem orderItem) {
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(INSERT_ORDER_ITEM);){
			
			pstmt.setInt(1, orderItem.getOrderId());
			pstmt.setString(2, orderItem.getItemName());
			pstmt.setInt(3, orderItem.getMenuId());
			pstmt.setDouble(4, orderItem.getTotalAmount());
			pstmt.setInt(5, orderItem.getQuantity());
			
			int res = pstmt.executeUpdate();
			
			System.out.println("Added "+res);
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		
	}

	@Override
	public void updateOrderItem(OrderItem order) {
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(UPDATE_ORDER_ITEM);){

			pstmt.setInt(1, order.getOrderId());
			pstmt.setString(2, order.getItemName());
			pstmt.setInt(3, order.getMenuId());
			pstmt.setDouble(4, order.getTotalAmount());
			pstmt.setInt(5, order.getQuantity());
			
			
			pstmt.setInt(6, order.getOrderItemId());

			int res = pstmt.executeUpdate();

			System.out.println("Updated : " + res); 


		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

	@Override
	public void deleteOrderItem(int orderItemId) {
		
		
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(DELETE_ORDER_ITEM);){

			pstmt.setInt(1, orderItemId);
			

			int res = pstmt.executeUpdate();

			System.out.println("Deleted : " + res); 


		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}



	@Override
	public List<OrderItem> getAllOrderItem(int orderId) {
		ArrayList<OrderItem> list = new ArrayList<OrderItem>();
		
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_ALL_ORDER_ITEM);){

			pstmt.setInt(1, orderId);
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()) {
				int orderItemId = res.getInt("orderItemId");
				String itemName = res.getString("itemName");
				int menuId = res.getInt("menuId");
				double totalAmount = res.getDouble("totalAmount");
				int quantity = res.getInt("quantity");
				
				OrderItem item  = new OrderItem(orderItemId, itemName, menuId, totalAmount, quantity);
				
				list.add(item);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return list;
	}

	

}

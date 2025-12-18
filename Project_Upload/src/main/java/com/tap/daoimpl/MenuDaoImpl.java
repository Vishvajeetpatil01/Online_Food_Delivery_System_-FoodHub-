package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.MenuDao;
import com.tap.model.Menu;
import com.tap.util.DBConnection;

public class MenuDaoImpl implements MenuDao {
	
	private static final String INSERT_MENU = "INSERT into menu (menuId, menuName, price, isAvailable, description, restaurantId)"
			+ "values(?,?,?,?,?,?,?,?)";

	private static final String UPDATE_MENU = "UPDATE menu SET menuName = ?, price = ?, isAvailable = ?, description = ?, restaurantId = ? WHERE userId = ?";

	private static final String GET_MENU = "SELECT * from menu WHERE menuId = ?";

	private static final String DELETE_MENU = "DELETE from menu WHERE menuId = ? ";
	
	private static final String ALL_MENU = "SELECT * from menu";
	
	private static final String ALL_MENU_BY_RES = "SELECT * from menu WHERE restaurantId = ?";
	

// Get Menu
	@Override
	public Menu getMenu(int menuId) {
		Menu menu = null;
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(GET_MENU);){
			
			pstmt.setInt(1, menuId);
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()){
				String menuName = res.getString("menuName");
				int price = res.getInt("price");
				String isAvailable = res.getString("isAvailable");
				String description = res.getString("description");
				String imageURL = res.getString("imageURL");
				int restaurantId = res.getInt("restaurantId");
				
				menu = new Menu(menuName, price, isAvailable, description, imageURL, restaurantId);
				
			}
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return menu;
	}

	
	
// ADD Menu	
	@Override
	public void addMenu(Menu menu) {
		
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(INSERT_MENU);){

			pstmt.setInt(1, menu.getMenuId());
			pstmt.setString(2, menu.getMenuName());
			pstmt.setInt(3, menu.getPrice());
			pstmt.setString(4, menu.getIsAvailable());
			pstmt.setString(5, menu.getDescription());
			pstmt.setString(6, menu.getImageURL());
			pstmt.setInt(7, menu.getRestaurantId());

			int res = pstmt.executeUpdate();

			System.out.println(res);

		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}
	
//	UPDATE MENU
	
	@Override
	public void updateMenu(Menu menu) {
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(UPDATE_MENU);){

			pstmt.setString(1, menu.getMenuName());
			pstmt.setInt(2, menu.getPrice());
			pstmt.setString(3, menu.getIsAvailable());
			pstmt.setString(4, menu.getDescription());
			pstmt.setInt(5, menu.getRestaurantId());
			pstmt.setInt(6, menu.getMenuId());

			int res = pstmt.executeUpdate();

			System.out.println("Updated : " + res); 


		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

//	DELETE MENU
	
	@Override
	public void deleteMenu(int menuId) {
	
		try(Connection connection = (Connection) DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(DELETE_MENU);){
				
				pstmt.setInt(1, menuId);
				
				int res = pstmt.executeUpdate();
				
				System.out.println("Deleted : "+res);
				
			}catch(Exception e) {
				e.printStackTrace();
			}
		
	}

	
//	List of All Menu
	
	@Override
	public List<Menu> getAllMenu() {
		
		ArrayList<Menu> list = new ArrayList<Menu>();
		
		try(Connection connection = (Connection) DBConnection.getConnection();
		PreparedStatement statement = connection.prepareStatement(ALL_MENU);){
		
			ResultSet res = statement.executeQuery();
			
			while(res.next()) {
				int menuId = res.getInt("menuId");
				String menuName = res.getString("menuName");
				int price = res.getInt("price");
				String isAvailable = res.getString("isAvailable");
				String description = res.getString("description");
				String imageURL = res.getString("imageURL");
				int restaurantId = res.getInt("restaurantId");
				
				Menu menu = new Menu(menuId, menuName, price, isAvailable, description, imageURL, restaurantId);
				
				list.add(menu);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return list;
	}
		
		

	@Override
	public List<Menu> getAllMenuByRestaurantId(int restaurantId) {
		
		ArrayList<Menu> list = new ArrayList<Menu>();
		
		try(Connection connection = DBConnection.getConnection();
				PreparedStatement pstmt = connection.prepareStatement(ALL_MENU_BY_RES);){
			
			pstmt.setInt(1, restaurantId);
			
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next()) {
				int menuId = res.getInt("menuId");
				String menuName = res.getString("menuName");
				int price = res.getInt("price");
				String isAvailable = res.getString("isAvailable");
				String description = res.getString("description");
				String imageURL = res.getString("imageURL");
				String menuType = res.getString("menuType");
				
				Menu menu = new Menu(menuId, menuName, price, isAvailable, description, imageURL, menuType);
				
				list.add(menu);
			}
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return list;
	}
}

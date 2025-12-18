package com.tap.dao;

import java.util.List;

import com.tap.model.Menu;

public interface MenuDao {
	
	Menu getMenu(int menuId);
	void addMenu(Menu menu);
	void updateMenu(Menu menu);
	void deleteMenu(int menuId);
	List<Menu> getAllMenu();
	List<Menu> getAllMenuByRestaurantId(int restaurantId);
}

package com.tap.model;
// POJO class for Menu
public class Menu {
	
	private int menuId;
	private String menuName;
	private int price;
	private String isAvailable;
	private String description;
	private String imageURL;
	private int restaurantId; // foreign key
	private String menuType;
	
	public Menu() {
		
	}

	public Menu(int menuId, String menuName, int price, String isAvailable, String description, String imageURL,
			int restaurantId) {
		super();
		this.menuId = menuId;
		this.menuName = menuName;
		this.price = price;
		this.isAvailable = isAvailable;
		this.description = description;
		this.imageURL = imageURL;
		this.restaurantId = restaurantId;
		
	}
// 	for menu by restaurant
	public Menu(int menuId, String menuName, int price, String isAvailable, String description, String imageURL, String menuType) {
		super();
		this.menuId = menuId;
		this.menuName = menuName;
		this.price = price;
		this.isAvailable = isAvailable;
		this.description = description;
		this.imageURL = imageURL;
		this.menuType = menuType;
	}
//	for get all menu
	public Menu(String menuName, int price, String isAvailable, String description, String imageURL,
			int restaurantId) {
		super();
		this.menuName = menuName;
		this.price = price;
		this.isAvailable = isAvailable;
		this.description = description;
		this.imageURL = imageURL;
		this.restaurantId = restaurantId;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public String getMenuName() {
		return menuName;
	}

	public void setMenuName(String menuName) {
		this.menuName = menuName;
	}

	public int getPrice() {
		return price;
	}

	public void setPrice(int price) {
		this.price = price;
	}

	public String getIsAvailable() {
		return isAvailable;
	}

	public void setIsAvailable(String isAvailable) {
		this.isAvailable = isAvailable;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getImageURL() {
		return imageURL;
	}

	public void setImageURL(String imageURL) {
		this.imageURL = imageURL;
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getMenuType() {
		return menuType;
	}

	public void setMenuType(String menuType) {
		this.menuType = menuType;
	}
	
	
	
}

package com.tap.model;
// POJO class for Restaurant

public class Restaurant {
	
	private int restaurantId;
	private String restaurantName;
	private String address;
	private double rating;
	private String cuisine; // type of dishes
	private String deliveryTime;
	private String isActive;
	private String imageURL;
	private int admin_userId; // foreign key
	private String description;
	
	public Restaurant() {
		
	}
	
	public Restaurant(String restaurantName, String description) {
		this.restaurantName = restaurantName;
		this.description = description;
	}

	public Restaurant(int restaurantId, String restaurantName, String address, double rating, String cuisine,
			String deliveryTime, String isActive, String imageURL, int admin_userId, String description) {
		super();
		this.restaurantId = restaurantId;
		this.restaurantName = restaurantName;
		this.address = address;
		this.rating = rating;
		this.cuisine = cuisine;
		this.deliveryTime = deliveryTime;
		this.isActive = isActive;
		this.imageURL = imageURL;
		this.admin_userId = admin_userId;
		this.description = description;
	}
	
	
	public Restaurant(String restaurantName, String address, double rating, String cuisine,
			String deliveryTime, String isActive, String imageURL, int admin_userId, String description) {
		super();
		this.restaurantName = restaurantName;
		this.address = address;
		this.rating = rating;
		this.cuisine = cuisine;
		this.deliveryTime = deliveryTime;
		this.isActive = isActive;
		this.imageURL = imageURL;
		this.admin_userId = admin_userId;
		this.description = description;
	}

//	for getRestaurant()	
	public Restaurant(String restaurantName, String address, double rating, String cuisine,
			String deliveryTime, String isActive, String imageURL, int admin_userId) {
		super();
		this.restaurantName = restaurantName;
		this.address = address;
		this.rating = rating;
		this.cuisine = cuisine;
		this.deliveryTime = deliveryTime;
		this.isActive = isActive;
		this.imageURL = imageURL;
		this.admin_userId = admin_userId;
	}


	public int getRestaurantId() {
		return restaurantId;
	}


	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}


	public String getRestaurantName() {
		return restaurantName;
	}


	public void setRestaurantName(String restaurantName) {
		this.restaurantName = restaurantName;
	}


	public String getAddress() {
		return address;
	}


	public void setAddress(String address) {
		this.address = address;
	}


	public double getRating() {
		return rating;
	}


	public void setRating(double rating) {
		this.rating = rating;
	}


	public String getCuisine() {
		return cuisine;
	}


	public void setCuisine(String cuisine) {
		this.cuisine = cuisine;
	}


	public String getDeliveryTime() {
		return deliveryTime;
	}


	public void setDeliveryTime(String deliveryTime) {
		this.deliveryTime = deliveryTime;
	}


	public String getIsActive() {
		return isActive;
	}


	public void setIsActive(String isActive) {
		this.isActive = isActive;
	}


	public String getImageURL() {
		return imageURL;
	}


	public void setImageURL(String imageURL) {
		this.imageURL = imageURL;
	}


	public int getAdmin_userId() {
		return admin_userId;
	}


	public void setAdmin_userId(int admin_userId) {
		this.admin_userId = admin_userId;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}
	
	
}

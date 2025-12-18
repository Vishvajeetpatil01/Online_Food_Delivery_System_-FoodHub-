package com.tap.model;
// POJO class for Order Item
public class OrderItem {
	
	private int orderItemId;
	private int orderId;
	private String itemName;
	private int menuId;
	private double totalAmount;
	private int quantity;
	
	public OrderItem() {
		// TODO Auto-generated constructor stub
	}

	public OrderItem(int orderItemId, int orderId, String itemName, int menuId, double totalAmount) {
		super();
		this.orderItemId = orderItemId;
		this.orderId = orderId;
		this.itemName = itemName;
		this.menuId = menuId;
		this.totalAmount = totalAmount;
	}
	
	public OrderItem(int orderId, String itemName, int menuId, double totalAmount) {
		super();
		this.orderId = orderId;
		this.itemName = itemName;
		this.menuId = menuId;
		this.totalAmount = totalAmount;
	}
	
	
	public OrderItem(int orderId, String itemName, int menuId, double totalAmount, int quantity) {
		super();
		this.orderId = orderId;
		this.itemName = itemName;
		this.menuId = menuId;
		this.totalAmount = totalAmount;
		this.quantity = quantity;
	}

	public int getOrderItemId() {
		return orderItemId;
	}

	public void setOrderItemId(int orderItemId) {
		this.orderItemId = orderItemId;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public String getItemName() {
		return itemName;
	}

	public void setItemName(String itemName) {
		this.itemName = itemName;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public double getTotalAmount() {
		return totalAmount;
	}

	public void setTotalAmount(double totalAmount) {
		this.totalAmount = totalAmount;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	
}

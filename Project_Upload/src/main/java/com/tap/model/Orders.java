package com.tap.model;

import java.sql.Timestamp;
import java.util.List;

public class Orders {
	private int orderId;
	private Timestamp date;
	private int restaurantId;
	private int userId;
	private double totalAmount;
	private String paymentMethod;
	private String address;
	private String status;
	private double itemTotal;
	private double deliveryFee;
	private double platformFee;
	private double gst;
	private double discount;
	private List<OrderItem> list;
	
	public Orders() {
		// TODO Auto-generated constructor stub
	}

	

	public Orders(int orderId, Timestamp date, int restaurantId, int userId, double totalAmount, String paymentMethod,
			String address, String status, double itemTotal, double deliveryFee, double platformFee, double gst,
			double discount, List<OrderItem> list) {
		super();
		this.orderId = orderId;
		this.date = date;
		this.restaurantId = restaurantId;
		this.userId = userId;
		this.totalAmount = totalAmount;
		this.paymentMethod = paymentMethod;
		this.address = address;
		this.status = status;
		this.itemTotal = itemTotal;
		this.deliveryFee = deliveryFee;
		this.platformFee = platformFee;
		this.gst = gst;
		this.discount = discount;
		this.list = list;
	}
	
	public Orders(int orderId, Timestamp date, int restaurantId, int userId, double totalAmount, String paymentMethod,
			String address, String status, double itemTotal, double deliveryFee, double platformFee, double gst,
			double discount) {
		super();
		this.orderId = orderId;
		this.date = date;
		this.restaurantId = restaurantId;
		this.userId = userId;
		this.totalAmount = totalAmount;
		this.paymentMethod = paymentMethod;
		this.address = address;
		this.status = status;
		this.itemTotal = itemTotal;
		this.deliveryFee = deliveryFee;
		this.platformFee = platformFee;
		this.gst = gst;
		this.discount = discount;
	}
	
	public Orders(int orderId, Timestamp date, int restaurantId, double totalAmount, String paymentMethod,
			String address, String status, double itemTotal, double deliveryFee, double platformFee, double gst,
			double discount) {
		super();
		this.orderId = orderId;
		this.date = date;
		this.restaurantId = restaurantId;
		this.totalAmount = totalAmount;
		this.paymentMethod = paymentMethod;
		this.address = address;
		this.status = status;
		this.itemTotal = itemTotal;
		this.deliveryFee = deliveryFee;
		this.platformFee = platformFee;
		this.gst = gst;
		this.discount = discount;
	}
	
	
	public Orders(Timestamp date, int restaurantId, int userId, double totalAmount, String paymentMethod,
			String address, String status, double itemTotal, double deliveryFee, double platformFee, double gst,
			double discount) {
		super();
		this.date = date;
		this.restaurantId = restaurantId;
		this.userId = userId;
		this.totalAmount = totalAmount;
		this.paymentMethod = paymentMethod;
		this.address = address;
		this.status = status;
		this.itemTotal = itemTotal;
		this.deliveryFee = deliveryFee;
		this.platformFee = platformFee;
		this.gst = gst;
		this.discount = discount;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public Timestamp getDate() {
		return date;
	}

	public void setDate(Timestamp date) {
		this.date = date;
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public double getTotalAmount() {
		return totalAmount;
	}

	public void setTotalAmount(double totalAmount) {
		this.totalAmount = totalAmount;
	}

	public String getPaymentMethod() {
		return paymentMethod;
	}

	public void setPaymentMethod(String paymentMethod) {
		this.paymentMethod = paymentMethod;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public double getItemTotal() {
		return itemTotal;
	}

	public void setItemTotal(double itemTotal) {
		this.itemTotal = itemTotal;
	}

	public double getDeliveryFee() {
		return deliveryFee;
	}

	public void setDeliveryFee(double deliveryFee) {
		this.deliveryFee = deliveryFee;
	}

	public double getPlatformFee() {
		return platformFee;
	}

	public void setPlatformFee(double platformFee) {
		this.platformFee = platformFee;
	}

	public double getGst() {
		return gst;
	}

	public void setGst(double gst) {
		this.gst = gst;
	}

	public double getDiscount() {
		return discount;
	}

	public void setDiscount(double discount) {
		this.discount = discount;
	}

	public List<OrderItem> getList() {
		return list;
	}

	public void setList(List<OrderItem> list) {
		this.list = list;
	}



	@Override
	public String toString() {
		return "Orders [orderId=" + orderId + ", date=" + date + ", restaurantId=" + restaurantId + ", userId=" + userId
				+ ", totalAmount=" + totalAmount + ", paymentMethod=" + paymentMethod + ", address=" + address
				+ ", status=" + status + ", itemTotal=" + itemTotal + ", deliveryFee=" + deliveryFee + ", platformFee="
				+ platformFee + ", gst=" + gst + ", discount=" + discount + ", list=" + list + "]";
	}
	
	
	

}

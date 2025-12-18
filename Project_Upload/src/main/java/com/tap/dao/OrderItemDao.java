package com.tap.dao;

import java.util.List;
import com.tap.model.OrderItem;

public interface OrderItemDao {

	OrderItem getOrderItem(int orderItemId);
	void addOrderItem(OrderItem orderItem);
	void updateOrderItem(OrderItem order);
	void deleteOrderItem(int orderItemId);
	List<OrderItem> getAllOrderItem(int orderId);
	
}

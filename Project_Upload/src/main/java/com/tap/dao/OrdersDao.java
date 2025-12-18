package com.tap.dao;

import java.util.List;
import com.tap.model.Orders;

public interface OrdersDao {
	
	Orders getOrder(int orderId);
	int addOrder(Orders order);
	void updateOrder(Orders order);
	void deleteOrder(int orderId);
	List<Orders> getAllOrders();
	List<Orders> getAllOrdersByUser(int userId);
}

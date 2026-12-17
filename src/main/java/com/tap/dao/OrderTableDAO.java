package com.tap.dao;

import java.util.List;
import com.tap.model.OrderTable;


public interface OrderTableDAO {
	int  addOrderTable(OrderTable ordertable);
	OrderTable getOrderTable(int orderid);
	void updateOrderTable(OrderTable orderTable);
	void deleteOrderTable(int orderid);
	List<OrderTable> getAllOrderTable();
	List<OrderTable> getOrdersByUserId(int userid);

}

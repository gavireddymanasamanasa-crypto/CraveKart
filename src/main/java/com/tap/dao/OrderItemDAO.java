
package com.tap.dao;

import java.util.List;
import com.tap.model.OrderItem;

public interface OrderItemDAO {

    void addOrderItem(OrderItem orderitem);

    OrderItem getOrderItem(int orderitemid);

    void updateOrderItem(OrderItem orderitem);

    void deleteOrderItem(int orderitemid);

    List<OrderItem> getAllOrderItem();

	List<OrderItem> getOrderItemsByOrderId(int orderid);
}
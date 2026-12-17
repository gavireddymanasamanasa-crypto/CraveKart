package com.tap.model;

import java.math.BigDecimal;

public class OrderItem {
	private int orderitemid;
	private int orderid;
    private int  quantity;
    private BigDecimal itemtotal;
    private int menuid ;
public OrderItem() {
    	
    }
public OrderItem(int orderitemid, int orderid, int quantity, BigDecimal itemtotal, int menuid) {
	
	this.orderitemid = orderitemid;
	this.orderid = orderid;
	this.quantity = quantity;
	this.itemtotal = itemtotal;
	this.menuid = menuid;
}


public OrderItem(int orderid, int quantity, BigDecimal itemtotal, int menuid) {
	super();
	this.orderid = orderid;
	this.quantity = quantity;
	this.itemtotal = itemtotal;
	this.menuid = menuid;
}
public OrderItem(int orderitemid, int quantity, BigDecimal itemtotal) {
	super();
	this.orderitemid = orderitemid;
	this.quantity = quantity;
	this.itemtotal = itemtotal;
}
public int getOrderitemid() {
	return orderitemid;
}
public void setOrderitemid(int orderitemid) {
	this.orderitemid = orderitemid;
}
public int getOrderid() {
	return orderid;
}
public void setOrderid(int orderid) {
	this.orderid = orderid;
}
public int getQuantity() {
	return quantity;
}
public void setQuantity(int quantity) {
	this.quantity = quantity;
}
public BigDecimal getItemtotal() {
	return itemtotal;
}
public void setItemtotal(BigDecimal itemtotal) {
	this.itemtotal = itemtotal;
}
public int getMenuid() {
	return menuid;
}
public void setMenuid(int menuid) {
	this.menuid = menuid;
}
@Override
public String toString() {
	return "OrderItem [orderitemid=" + orderitemid + ", orderid=" + orderid + ", quantity=" + quantity + ", itemtotal="
			+ itemtotal + ", menuid=" + menuid + "]";
}

   
  
    

}


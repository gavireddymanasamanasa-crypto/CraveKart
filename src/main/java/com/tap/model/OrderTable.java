package com.tap.model;

import java.math.BigDecimal;

import java.sql.Timestamp;

public class OrderTable {
	private int orderid;
	private int userid;
    private Timestamp orderdate;
    private  BigDecimal totalamount;
    private String status;
    private String paymentmethod;
    private int  restaurantid ;
    
    
    public OrderTable() {
    	
    }
    public OrderTable(int orderid, int userid, Timestamp orderdate, BigDecimal totalamount, String status,String paymentmethod,int restaurantid 
			 ){
		super();
		this.orderid = orderid;
		this.userid = userid;
		this.orderdate=orderdate;
		this.totalamount=totalamount;
		this.status=status;
		this.paymentmethod=paymentmethod;
		this.restaurantid =restaurantid;
	}
    
    
    
    


	public OrderTable(int orderid, BigDecimal totalamount, String status, String paymentmethod, int restaurantid) {
		super();
		this.orderid = orderid;
		this.totalamount = totalamount;
		this.status = status;
		this.paymentmethod = paymentmethod;
		this.restaurantid = restaurantid;
	}
	public OrderTable(Timestamp orderdate, BigDecimal totalamount, String status, String paymentmethod) {
		super();
		this.orderdate = orderdate;
		this.totalamount = totalamount;
		this.status = status;
		this.paymentmethod = paymentmethod;
	}
	public int getOrderid() {
		return orderid;
	}
	public void setOrderid(int orderid) {
		this.orderid = orderid;
	}
	public int getUserid() {
		return userid;
	}
	public void setUserid(int userid) {
		this.userid = userid;
	}
	public Timestamp getOrderdate() {
		return orderdate;
	}
	public void setOrderdate(Timestamp orderdate) {
		this.orderdate = orderdate;
	}
	public BigDecimal getTotalamount() {
		return totalamount;
	}
	public void setTotalamount(BigDecimal totalamount) {
		this.totalamount = totalamount;
	}
	
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getPaymentmethod() {
		return paymentmethod;
	}
	public void setPaymentmethod(String paymentmethod) {
		this.paymentmethod = paymentmethod;
	}
	public int getRestaurantid() {
		return restaurantid;
	}
	public void setRestaurantid(int restaurantid) {
		this.restaurantid = restaurantid;
	}
	@Override
	public String toString() {
		return "OrderTable [orderid=" + orderid + ", userid=" + userid + ", orderdate=" + orderdate + ", totalamount="
				+ totalamount + ", status=" + status + ", paymentmethod=" + paymentmethod + ", restaurantid="
				+ restaurantid + "]";
	}
	
	
	
}

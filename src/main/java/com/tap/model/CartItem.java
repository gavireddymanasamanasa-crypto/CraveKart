package com.tap.model;

public class CartItem {
	private int menuId;
	private String itemname;
	private double price;
	private int quantity;
	private int restaurantid;
	public CartItem() {
		
	}
	public CartItem(int menuId, String itemname, double price, int quantity, int restaurantid) {
		super();
		this.menuId = menuId;
		this.itemname = itemname;
		this.price = price;
		this.quantity = quantity;
		this.restaurantid = restaurantid;
	}
	public int getMenuId() {
		return menuId;
	}
	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}
	public String getItemname() {
		return itemname;
	}
	public void setItemname(String itemname) {
		this.itemname = itemname;
	}
	public double getPrice() {
		return price;
	}
	public void setPrice(double price) {
		this.price = price;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	public int getRestaurantid() {
		return restaurantid;
	}
	public void setRestaurantid(int restaurantid) {
		this.restaurantid = restaurantid;
	}
	@Override
	public String toString() {
		return "CartItem [menuId=" + menuId + ", itemname=" + itemname + ", price=" + price + ", quantity=" + quantity
				+ ", restaurantid=" + restaurantid + "]";
	}
	
	

}

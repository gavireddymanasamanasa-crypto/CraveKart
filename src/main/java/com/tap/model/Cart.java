package com.tap.model;

import java.util.HashMap;

public class Cart {
	HashMap<Integer,CartItem> items;
	public Cart() {
		items=new HashMap<Integer,CartItem>();
	}

	public HashMap<Integer, CartItem> getItems() {
		return items;
	}

	public void setItems(HashMap<Integer, CartItem> items) {
		this.items = items;
	}

	public void addItem(CartItem cartitem) {
		int menuId=cartitem.getMenuId();
		if(items.containsKey(menuId)) {
			CartItem exsitingCartItem=items.get(menuId);
			exsitingCartItem.setQuantity(exsitingCartItem.getQuantity()+1);
		}
		else {
			items.put(menuId,cartitem);
		}
	
	
		
	}

	public void updateItem(int menuId, int quantity) {
		
		
		CartItem existingCartItem=items.get(menuId);
		 existingCartItem.setQuantity(quantity);
		
		
	}

	public void delete(int menuId) {
		items.remove(menuId);
		
	}

}

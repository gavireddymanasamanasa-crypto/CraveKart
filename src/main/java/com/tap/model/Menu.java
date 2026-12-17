package com.tap.model;
import java.math.BigDecimal;

public class Menu {
	private int menuid;
	private int restaurantid;
    private String itemname;
    private String description;
    private BigDecimal price;
   
   
    private boolean isAvailable;
    private String imagePath;
    
    public Menu() {
    	
    }
    public Menu (int menuid, int restaurantid, String itemname, String description, BigDecimal price, boolean isAvailable,
			 String imagePath) {
		super();
		this.menuid = menuid;
		this.restaurantid = restaurantid;
		this.itemname = itemname;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		
		this.imagePath = imagePath;
	}
    
    

	public Menu(String itemname, String description, BigDecimal price, boolean isAvailable, String imagePath) {
		super();
		this.itemname = itemname;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.imagePath = imagePath;
	}
	public int getMenuid() {
		return menuid;
	}

	public void setMenuid(int menuid) {
		this.menuid = menuid;
	}

	public int getRestaurantid() {
		return restaurantid;
	}

	public void setRestaurantid(int restaurantid) {
		this.restaurantid = restaurantid;
	}

	public String getItemname() {
		return itemname;
	}

	public void setItemname(String itemname) {
		this.itemname = itemname;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public BigDecimal getPrice() {
		return price;
	}

	public void setPrice(BigDecimal price) {
		this.price = price;
	}

	public boolean getIsAvailable() {
		return isAvailable;
	}

	public void setAvailable(boolean isAvailable) {
		this.isAvailable = isAvailable;
	}
	

	public String getImagePath() {
		return imagePath;
	}

	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}
	@Override
	public String toString() {
		return "Menu [menuid=" + menuid + ", restaurantid=" + restaurantid + ", itemname=" + itemname + ", description="
				+ description + ", price=" + price + ", isAvailable=" + isAvailable + ", imagePath=" + imagePath + "]";
	}
	
    

}



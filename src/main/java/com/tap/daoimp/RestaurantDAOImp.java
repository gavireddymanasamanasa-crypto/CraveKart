package com.tap.daoimp;


import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import java.util.ArrayList;
import java.util.List;

import com.tap.model.Menu;
import com.tap.model.Restaurant;
import com.tap.model.User;
import com.tap.dao.RestaurantDAO;

import com.tap.utility.DbConnection;

public class RestaurantDAOImp implements RestaurantDAO{
	public void addRestaurant(Restaurant restaurant) {
		// TODO Auto-generated method stub

		String INSERT_QUERY =
				"INSERT INTO Restaurant (name,cuisineType,deliveryTime,address,rating,isActive,imagePath) VALUES (?, ?, ?, ?, ?, ?, ?)";

		Connection con=DbConnection.getConnection();
		try{
			PreparedStatement pstmt=con.prepareStatement(INSERT_QUERY);
			pstmt.setString(1, restaurant.getName());
			pstmt.setString(2, restaurant.getCuisineType());
			pstmt.setInt(3,  restaurant.getDeliveryTime());
			pstmt.setString(4,  restaurant.getAddress());
			pstmt.setDouble(5, restaurant.getRating());
			pstmt.setBoolean(6, restaurant.getIsActive());
			pstmt.setString(7, restaurant.getImagePath());

			System.out.println("setted");

			pstmt.executeUpdate();
			System.out.println("exe");
		}
		catch(SQLException e) {
			System.out.println(e.getMessage());
		}
		


	}
	@Override
	public Restaurant getRestaurant(int restaurantid) {
		// TODO Auto-generated method stub
		String SELECT_QUERY="select * from restaurant  where restaurantid=?";
		Restaurant restaurant=null;
		Connection con=DbConnection.getConnection();
		try {
			PreparedStatement pstmt=con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, restaurantid);
			ResultSet res=pstmt.executeQuery();
			while(res.next())
			{
				restaurant=getRestaurantFromResultSet(res);
			}
		}
		catch(SQLException e) {
			System.out.println(e.getMessage());
		}
		return restaurant;
	}

public static Restaurant getRestaurantFromResultSet(ResultSet res)
        throws SQLException {

	int restaurantid = res.getInt("restaurantid");
    String name = res.getString("name");
    String cuisineType = res.getString("cuisineType");
    int deliveryTime = res.getInt("deliveryTime");
    String address = res.getString("address");
    double rating = res.getDouble("rating");
    boolean isActive = res.getBoolean("isActive");
    String imagePath = res.getString("imagePath");

    Restaurant restaurant = new Restaurant(
    		restaurantid,name, cuisineType, deliveryTime, address,
        rating, isActive, imagePath
    );

    return restaurant;
}
@Override
public void updateRestaurant(Restaurant restaurant) {
	// TODO Auto-generated method stub
	String UPDATE_QUERY="update restaurant  set name=?,cuisinetype=?,deliverytime=?,address=?,rating=?,isActive=? where restaurantid=?";
	Connection con=DbConnection.getConnection();
	try {
		PreparedStatement pstmt=con. prepareStatement(UPDATE_QUERY);
		pstmt.setString(1, restaurant.getName());
		pstmt.setString(2, restaurant.getCuisineType());
		pstmt.setInt(3, restaurant.getDeliveryTime());
		pstmt.setString(4,restaurant.getAddress());
		pstmt.setDouble(5,restaurant.getRating());
		pstmt. setBoolean(6,restaurant.getIsActive());
		pstmt.setInt(7, restaurant.getRestaurantid());

		


		int i=pstmt.executeUpdate();
		System.out.println(i);


	}
	catch(SQLException e) {
		System.out.println(e.getMessage());
	}
	
}
@Override
public void deleteRestaurant(int restaurantid) {
	// TODO Auto-generated method stub
	String DELETE_QUERY="DELETE from restaurant  where restaurantid=? ";
	Connection con=DbConnection .getConnection();
	try {
		PreparedStatement pstmt=con.prepareStatement(DELETE_QUERY);
		pstmt.setInt(1,restaurantid);
		pstmt.executeUpdate();
	}
	catch(SQLException e) {
		System.out.println(e.getMessage());
	}

	
}
@Override
public List<Restaurant> getAllRestaurant() {

	// TODO Auto-generated method stub
	String SELECT_QUERY="select * from restaurant";
	List<Restaurant>restaurant=new ArrayList<Restaurant>();
	Connection con=DbConnection.getConnection();
	try {
		Statement stmt=con.createStatement();
		ResultSet res=stmt.executeQuery(SELECT_QUERY);
		while(res.next()) {
			Restaurant r=getRestaurantFromResultSet(res);
			restaurant.add(r);
		}
	}
	catch(SQLException e) {
		System.out.println(e.getMessage());
	}
	return restaurant;
}
public List<Menu> getMenu(int i) {
	// TODO Auto-generated method stub
	return null;
}


}

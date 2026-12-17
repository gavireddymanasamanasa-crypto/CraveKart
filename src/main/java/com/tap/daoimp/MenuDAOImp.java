package com.tap.daoimp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;
import com.tap.dao.MenuDAO;


import com.tap.model.Menu;
import com.tap.model.Restaurant;
import com.tap.utility.DbConnection;

public class MenuDAOImp implements MenuDAO {
	
		public void addMenu(Menu menu) {
			// TODO Auto-generated method stub

			String INSERT_QUERY =
					"INSERT INTO menu (restaurantid,itemname,description,price,isAvailable,imagePath) VALUES (?, ?, ?, ?,?,?)";

			Connection con=DbConnection.getConnection();
			try{
				PreparedStatement pstmt=con.prepareStatement(INSERT_QUERY);
				pstmt.setInt(1, menu.getRestaurantid());
				pstmt.setString(2, menu.getItemname());
				pstmt.setString(3, menu.getDescription());
				pstmt.setBigDecimal(4, menu.getPrice());
				pstmt.setBoolean(5, menu.getIsAvailable());
				
				
				pstmt.setString(6, menu.getImagePath());

				System.out.println("setted");

				pstmt.executeUpdate();
				System.out.println("exe");
			}
			catch(SQLException e) {
				System.out.println(e.getMessage());
			}
			


		}
		@Override
		public Menu getMenu(int menuid) {
			// TODO Auto-generated method stub
			String SELECT_QUERY="select * from menu  where menuid=?";
			Menu menu=null;
			Connection con=DbConnection.getConnection();
			try {
				PreparedStatement pstmt=con.prepareStatement(SELECT_QUERY);
				pstmt.setInt(1, menuid);
				ResultSet res=pstmt.executeQuery();
				while(res.next())
				{
					menu=getMenuFromResultSet(res);
				}
			}
			catch(SQLException e) {
				System.out.println(e.getMessage());
			}
			return menu;
		}
		public static Menu getMenuFromResultSet(ResultSet res)
		        throws SQLException {
			int menuid=res.getInt("menuid");
			int restaurantid=res.getInt("restaurantid");
			

		    String itemname = res.getString("itemname");
		    String description = res.getString("description");
		    BigDecimal price = res.getBigDecimal("price");
		   
		    boolean isAvailable = res.getBoolean("isAvailable");
		    String imagePath = res.getString("imagePath");

		    Menu menu = new Menu(
		        menuid,restaurantid,itemname,description,price,isAvailable,imagePath
		    );

		    return menu;
		}
		@Override
		public void updateMenu(Menu menu) {
			// TODO Auto-generated method stub
			String UPDATE_QUERY="update menu  set itemname=?,description=?,price=?,isAvailable=? where menuid=?";
			Connection con=DbConnection.getConnection();
			try {
				PreparedStatement pstmt=con. prepareStatement(UPDATE_QUERY);
				pstmt.setString(1, menu.getItemname());
				pstmt.setString(2,menu.getDescription());
				pstmt.setBigDecimal(3,menu.getPrice());
				pstmt.setBoolean(4,menu.getIsAvailable());
				
				pstmt.setInt(5, menu.getMenuid());

				


				int i=pstmt.executeUpdate();
				System.out.println(i);


			}
			catch(SQLException e) {
				System.out.println(e.getMessage());
			}
			
			
		}
		@Override
		public void deleteMenu(int menuid) {
			// TODO Auto-generated method stub
			String DELETE_QUERY="DELETE from menu  where menuid=? ";
			Connection con=DbConnection .getConnection();
			try {
				PreparedStatement pstmt=con.prepareStatement(DELETE_QUERY);
				pstmt.setInt(1,menuid);
				pstmt.executeUpdate();
			}
			catch(SQLException e) {
				System.out.println(e.getMessage());
			}
			
			
		}
		@Override
		public List<Menu> getAllMenu(int restaurantid) {

		    String SELECT_QUERY = "SELECT * FROM menu WHERE restaurantid = ?";

		    List<Menu> menu = new ArrayList<Menu>();

		    try {
		        Connection con = DbConnection.getConnection();

		        PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

		        pstmt.setInt(1, restaurantid);

		        ResultSet res = pstmt.executeQuery();

		        while (res.next()) {

		            Menu r = getMenuFromResultSet(res);

		            menu.add(r);
		        }
		    }
		    catch (SQLException e) {
		        System.out.println(e.getMessage());
		    }

		    return menu;
		}

public void addMenu(int restaurantid, String itemname, String description,
        double price, boolean isAvailable, String imagePath) {

    String INSERT_QUERY = "INSERT INTO menu (restaurantid, itemname, description, price, isAvailable, imagePath) VALUES (?, ?, ?, ?, ?, ?)";

    Connection con = DbConnection.getConnection();

    try {
        PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);

        pstmt.setInt(1, restaurantid);
        pstmt.setString(2, itemname);
        pstmt.setString(3, description);
        pstmt.setDouble(4, price);
        pstmt.setBoolean(5, isAvailable);
        pstmt.setString(6, imagePath);

        pstmt.executeUpdate();

    } catch (SQLException e) {
        e.printStackTrace();
    }
}

public void updateMenu(int menuid, String itemname, String description,
        double price, boolean isAvailable, String imagePath) {

    String UPDATE_QUERY = "UPDATE menu SET itemname=?, description=?, price=?, isAvailable=?, imagePath=? WHERE menuid=?";

    Connection con = DbConnection.getConnection();

    try {
        PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);

        pstmt.setString(1, itemname);
        pstmt.setString(2, description);
        pstmt.setDouble(3, price);
        pstmt.setBoolean(4, isAvailable);
        pstmt.setString(5, imagePath);
        pstmt.setInt(6, menuid);

        pstmt.executeUpdate();

    } catch (SQLException e) {
        e.printStackTrace();
    }
}

			
	}
	



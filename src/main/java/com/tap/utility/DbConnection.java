package com.tap.utility;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DbConnection {
	private static final String URL="jdbc:mysql://localhost:3306/tapfoods";
	private static final String USERNAME="root";
	private static final String PASSWORD="manasa";
	public static Connection con;

	public static Connection getConnection() {
		try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		con=DriverManager.getConnection(URL,USERNAME,PASSWORD);
		
	}
		catch(ClassNotFoundException e) {
			System.out.println(e.getMessage());
		}
		catch(SQLException e) {
			System.out.println(e.getMessage());
		}
		return con;
	}

}

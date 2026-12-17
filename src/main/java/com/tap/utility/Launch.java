package com.tap.utility;
import com.tap.daoimp.OrderItemDAOImp;


import java.sql.Connection;
import com.tap.model.OrderItem;
import java.util.List;

import java.math.BigDecimal;
import java.sql.Timestamp;
import com.tap.dao.OrderItemDAO;



public class Launch {
	public static void main(String[]args) {
//Connection con=DbConnection.getConnection();
//System.out.println(con);
//	
	
	

//		Restaurant restaurant= new Restaurant(
//    "Manasa",
//    "Northern",
//     10,
//    "BTM",
//    5.0,
//    true,
//    "https://images.pexels.com/photos/11236818/pexels-photo-11236818.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1"
//    
//    
//);
//
//		RestaurantDAOImp rdaoimp = new RestaurantDAOImp();
//
//		rdaoimp.addRestaurant(restaurant);

//		UserDAOImp udaoimp = new UserDAOImp();
		
//		Restaurant restaurant=rdaoimp.getRestaurant(2);
////		
////		Restaurant restaurant=rdaoimp.getRestaurant(1);
//	restaurant.setCuisineType("Southern");
//		rdaoimp.updateRestaurant();
//		System.out.println(restaurant);
////		List<User>allUsers=udaoimp.getAllUser();
////		for(User u : allUsers) {
////			System.out.println(u);
////		}
/// 
//		RestaurantDAOImp rdaoimp = new RestaurantDAOImp();
//
//		Restaurant restaurant = rdaoimp.getRestaurant(1);
//		System.out.println(restaurant);
//
//		restaurant.setCuisineType("Southern");
//		
//
//		rdaoimp.updateRestaurant(restaurant);
//
//		System.out.println(restaurant);   update
//		
		

//		RestaurantDAOImp restaurantDAO = new RestaurantDAOImp();
//
//        int restaurantid = 1; // User ID you want to delete
//
//        restaurantDAO.deleteRestaurant(restaurantid);
//        System.out.println("res"); delete Restaurant 
        
		
//		List<Restaurant>allRestaurant=rdaoimp.getAllRestaurant();
//	for(Restaurant r : allRestaurant) {
//		System.out.println(r);  list
//	}
//	
//		
//		
//		 MenuDAOImp mdao = new MenuDAOImp();
//
//		    Menu menu = new Menu(
//		        "Chicken Biryani",
//		        "Spicy Chicken Biryani",
//		        new BigDecimal("250.00"),
//		        true,
//		        "https://www.whiskaffair.com/wp-content/uploads/2020/07/Chicken-Biryani-2-3.jpg"
//		    );
//		    menu.setRestaurantid(2);
//
//		    mdao.addMenu(menu);
		
		
//		 MenuDAOImp dao = new MenuDAOImp();
//
//	        Menu menu = dao.getMenu(2);
//
//	        if (menu != null) {
//	            System.out.println(menu);
//	        } else {
//	            System.out.println("Menu not found");
//	        }  
		
//	MenuDAOImp dao = new MenuDAOImp();
//
//       Menu menu = new Menu();
//
//       menu.setMenuid(2);
//
//      menu.setItemname("Chicken Biryani");
//
//       menu.setDescription("Special Spicy Chicken Biryani");
//
//       menu.setPrice(new BigDecimal("300.00"));
//
//       menu.setAvailable(true);
//
//       dao.updateMenu(menu);
//
//       System.out.println("Menu updated successfully!"); update
		
//	MenuDAOImp menuDAO = new MenuDAOImp();
//////		
//////		        int menuid = 1; // User ID you want to delete
//////		
//////		        menuDAO.deleteMenu(menuid);
//////		        System.out.println("res"); delete 
////		
//		MenuDAOImp mdaoimp = new MenuDAOImp();
//////
//////         List<Menu> allMenu = mdaoimp.getAllMenu();
//////
//////           for (Menu r : allMenu) {
//
//          System.out.println(r);
////////}
//		
//	List<Menu>allMenu=mdaoimp.getAllMenu();
//	for(Menu r : allMenu) {
//		System.out.println(r);
//	}
	
	
//////	}

//OrderTable order = new OrderTable();
//
//order.setOrderid(1);
//order.setUserid(1);
//order.setOrderdate(new Timestamp(System.currentTimeMillis()));
//order.setTotalamount(new BigDecimal("500.00"));
//order.setStatus("Pending");
//order.setPaymentmethod("UPI");
//order.setRestaurantid(2);
//
//OrderTableDAOImp dao = new OrderTableDAOImp();
//
//dao.addOrderTable(order); 
// 
		

//OrderTableDAOImp dao = new OrderTableDAOImp();
//
//OrderTable ordertable = dao.getOrderTable(1);
//
//if (ordertable != null) {
//   System.out.println(ordertable);
//} else {
//    System.out.println("OrderTable not found");
//}
//	OrderTableDAOImp dao = new OrderTableDAOImp();
//
//       OrderTable ordertable = new OrderTable(
//                1,
//               1,
//                Timestamp.valueOf("2026-11-01 10:30:00"),
//                new BigDecimal("750.00"),
//               "Delivered",
//                "UPI",
//               2
//       );
//
//       dao.updateOrderTable(ordertable);
//      System.out.println("res");
		

//        OrderTableDAOImp dao = new OrderTableDAOImp();
//
//        dao.deleteOrderTable(1);
		

//        OrderTableDAOImp dao = new OrderTableDAOImp();
//
//        List<OrderTable> list = dao.getAllOrderTable();
//
//        for (OrderTable r : list) {
//            System.out.println(r);
//        }
		
//		OrderItemDAO dao = new OrderItemDAOImp();
//
//	    OrderItem oi = new OrderItem();
//
//	    oi.setOrderitemid(1);
//	    oi.setOrderid(1);
//	    oi.setQuantity(2);
//	    oi.setItemtotal(new BigDecimal("500.00"));
//	    oi.setMenuid(2);
//
//	    dao.addOrderItem(oi);
		
//		OrderItemDAO dao = new OrderItemDAOImp();
//
//        OrderItem oi = dao.getOrderItem(1);
//
//        if (oi != null) {
//            System.out.println(oi);
//        } else {
//            System.out.println("Order Item not found");
//        }
		
//		OrderItemDAO dao = new OrderItemDAOImp();
//
//        OrderItem oi = new OrderItem();
//
//        oi.setOrderitemid(1);
//        oi.setOrderid(1);
//        oi.setQuantity(3);
//        oi.setItemtotal(new BigDecimal("750.00"));
//        oi.setMenuid(2);
//
//        dao.updateOrderItem(oi);
//        System.out.println("res");

//		OrderItemDAO dao = new OrderItemDAOImp();
//
//        dao.deleteOrderItem(1);
//        System.out.println("res");

//		 OrderItemDAO dao = new OrderItemDAOImp();
//
//	        List<OrderItem> orderitem = dao.getAllOrderItem();
//
//	        System.out.println(orderitem);
}
}


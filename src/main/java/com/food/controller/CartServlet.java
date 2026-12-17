package com.food.controller;

import java.io.IOException;


import com.tap.daoimp.MenuDAOImp;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
	
	  @Override
	    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {

	        req.getRequestDispatcher("/cart.jsp").forward(req, resp);
	    }

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
HttpSession session=req.getSession();
Cart cart=(Cart)session.getAttribute("cart");
session.setAttribute("cart", cart);
Integer oldrestaurantId=(Integer)session.getAttribute("restaurantid");
int restaurantid=Integer.parseInt(req.getParameter("restaurantid"));

		if(cart==null ||oldrestaurantId != restaurantid ) {
		 cart=new Cart();
		session.setAttribute("cart",  cart);
		session.setAttribute("restaurantid", restaurantid);
		}
	String action=req.getParameter("action");
		if(action.equals("add")) {
			addItemtoTheCart(cart,req);
			
		}
		else if(action.equals("update")) {
			updateItemsinCart(cart,req);
			
		}
		else if(action.equals("delete")) {
			deleteCartItem(cart,req);
			
		}
		resp.sendRedirect("cart.jsp");
		
	}

	private void deleteCartItem(Cart cart, HttpServletRequest req) {
		int menuId=Integer.parseInt(req.getParameter("menuId"));
		cart.delete(menuId);
		
	}

	private void updateItemsinCart(Cart cart, HttpServletRequest req) {
		int quantity=Integer.parseInt(req.getParameter("quantity"));
		int menuId=Integer.parseInt(req.getParameter("menuId"));
		cart.updateItem(menuId,quantity);
	
	}

	private void addItemtoTheCart(Cart cart, HttpServletRequest req) {
		HttpSession session=req.getSession();
		
		int menuId=Integer.parseInt(req.getParameter("menuId"));
		int quantity=Integer.parseInt(req.getParameter("quantity"));
		MenuDAOImp menudaoimp=new MenuDAOImp();
		Menu menu=menudaoimp.getMenu(menuId);
		session.setAttribute("restaurantid",menu.getRestaurantid());
		
		 CartItem cartitem = new CartItem(
				    menuId,
				    menu.getItemname(),
				    menu.getPrice().doubleValue(),
				    quantity,
				    menu.getRestaurantid()
				);
		cart.addItem(cartitem);
		
	}
	

}

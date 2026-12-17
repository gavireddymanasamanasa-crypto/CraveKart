package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.tap.daoimp.MenuDAOImp;
import com.tap.daoimp.RestaurantDAOImp;
import com.tap.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int restaurantid = Integer.parseInt(req.getParameter("restaurantid"));
		MenuDAOImp menuDAOImp = new MenuDAOImp();
		List<Menu> allMenuByrestaurant = menuDAOImp.getAllMenu(restaurantid);
		
req.setAttribute("allMenuByrestaurant", allMenuByrestaurant);
        
        RequestDispatcher rd = req.getRequestDispatcher("menu.jsp");
        rd.forward(req, resp);
	}

}

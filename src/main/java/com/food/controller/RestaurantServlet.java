
package com.food.controller;

import java.io.IOException;
import java.util.List;

import com.tap.daoimp.RestaurantDAOImp;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/callRestaurantServlet")
public class RestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        RestaurantDAOImp restaurantDAOImp = new RestaurantDAOImp();

        List<Restaurant> allRestaurant = restaurantDAOImp.getAllRestaurant();

        req.setAttribute("allRestaurant", allRestaurant);
        
        for (Restaurant restaurant : allRestaurant) {
			System.out.println(restaurant);
		}
        
        RequestDispatcher rd = req.getRequestDispatcher("restaurant.jsp");
        rd.forward(req, resp);
    }
}

package com.app.servlet;

import com.app.dao.RestaurantDAO;
import com.app.dao.impl.RestaurantDAOImpl;
import com.app.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RestaurantDAO dao = new RestaurantDAOImpl();
        List<Restaurant> list = dao.getAllRestaurant();

        System.out.println("Restaurants fetched in servlet: " + list.size());

        request.setAttribute("allRestaurants", list);

        RequestDispatcher rd =
                request.getRequestDispatcher("restaurant.jsp");
        rd.forward(request, response);
    }
}

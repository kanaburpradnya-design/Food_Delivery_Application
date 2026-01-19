package com.app.servlet;

import java.io.IOException;

import com.app.dao.impl.MenuDAOImpl;
import com.app.model.Cart;
import com.app.model.CartItem;
import com.app.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Cart cart = (Cart) session.getAttribute("cart");
        Integer oldRestaurantId = (Integer) session.getAttribute("oldRestaurantId");

        String action = req.getParameter("action");

        // ✅ FIX: Add More Items → Restaurants page
        if ("addMore".equals(action)) {
            resp.sendRedirect("restaurants"); // 🔥 FIXED HERE
            return;
        }

        String restaurantIdParam = req.getParameter("restaurantId");
        int restaurantId = Integer.parseInt(restaurantIdParam);

        // reset cart if new restaurant
        if (cart == null || oldRestaurantId == null || !oldRestaurantId.equals(restaurantId)) {
            cart = new Cart();
            session.setAttribute("cart", cart);
            session.setAttribute("oldRestaurantId", restaurantId);
        }

        if ("add".equals(action)) {
            addItem(req, cart);
        } else if ("update".equals(action)) {
            updateItem(req, cart);
        } else if ("remove".equals(action)) {
            removeItem(req, cart);
        }

        resp.sendRedirect("cart.jsp");
    }

    private void addItem(HttpServletRequest req, Cart cart) {

        int itemId = Integer.parseInt(req.getParameter("itemId"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        MenuDAOImpl dao = new MenuDAOImpl();
        Menu menu = dao.getMenu(itemId);

        CartItem item = new CartItem(
                itemId,
                menu.getItemName(),
                menu.getPrice(),
                quantity
        );

        cart.addItem(item);
    }

    private void updateItem(HttpServletRequest req, Cart cart) {

        int itemId = Integer.parseInt(req.getParameter("itemId"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        if (quantity <= 0) {
            cart.removeItem(itemId);
        } else {
            cart.updateItem(itemId, quantity);
        }
    }

    private void removeItem(HttpServletRequest req, Cart cart) {

        int itemId = Integer.parseInt(req.getParameter("itemId"));
        cart.removeItem(itemId);
    }
}

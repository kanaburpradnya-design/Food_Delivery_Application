package com.app.servlet;

import java.io.IOException;
import java.sql.Timestamp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.app.dao.impl.OrderDAOImpl;
import com.app.dao.impl.OrderItemDAOImpl;
import com.app.model.Cart;
import com.app.model.CartItem;
import com.app.model.Order;
import com.app.model.OrderItem;
import com.app.model.User;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    // ✅ FIX 1: HANDLE GET (AFTER LOGIN)
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // after login → show checkout page
        req.getRequestDispatcher("checkout.jsp").forward(req, resp);
    }

    // ✅ PLACE ORDER
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");
        Cart cart = (Cart) session.getAttribute("cart");
        Integer restaurantIdObj = (Integer) session.getAttribute("oldRestaurantId");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        if (cart == null || cart.getItems().isEmpty() || restaurantIdObj == null) {
            resp.sendRedirect("cart.jsp");
            return;
        }

        String address = req.getParameter("address");
        String paymentMode = req.getParameter("paymentMethod"); // must match JSP

        Order order = new Order();
        order.setUserId(user.getUserId());
        order.setRestaurantId(restaurantIdObj);
        order.setOrderDate(new Timestamp(System.currentTimeMillis()));
        order.setAddress(address);
        order.setPaymentMode(paymentMode);
        order.setStatus("Pending");

        double total = 0;
        for (CartItem item : cart.getItems().values()) {
            total += item.getTotalPrice();
        }
        order.setTotalAmount(total);

        try {
            OrderDAOImpl orderDAO = new OrderDAOImpl();
            int orderId = orderDAO.addOrder(order);

            OrderItemDAOImpl orderItemDAO = new OrderItemDAOImpl();
            for (CartItem item : cart.getItems().values()) {
                OrderItem oi = new OrderItem();
                oi.setOrderId(orderId);
                oi.setMenuId(item.getItemId());
                oi.setQuantity(item.getQuantity());
                oi.setItemTotal(item.getTotalPrice());
                orderItemDAO.addOrderItem(oi);
            }

            // clear cart
            session.removeAttribute("cart");
            session.removeAttribute("oldRestaurantId");

            // ✅ FINAL SUCCESS PAGE
            resp.sendRedirect("ordersuccess.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("checkout.jsp");
        }
    }
}

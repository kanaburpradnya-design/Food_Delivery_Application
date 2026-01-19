package com.app.dao.impl;

import com.app.dao.OrderItemDAO;
import com.app.model.OrderItem;
import com.app.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class OrderItemDAOImpl implements OrderItemDAO {

    @Override
    public boolean addOrderItem(OrderItem item) {
        String sql = "INSERT INTO order_item(orderId, menuId, totalAmount) VALUES(?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, item.getOrderId());
            ps.setInt(2, item.getMenuId());
            ps.setDouble(3, item.getTotalAmount());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}

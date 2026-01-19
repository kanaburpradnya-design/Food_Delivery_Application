package com.app.dao;

import com.app.model.Order;

public interface OrderDAO {
    int addOrder(Order order);
    Order getOrder(int orderId);
}

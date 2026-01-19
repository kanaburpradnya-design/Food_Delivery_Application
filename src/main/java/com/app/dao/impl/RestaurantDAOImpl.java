package com.app.dao.impl;

import com.app.dao.RestaurantDAO;
import com.app.model.Restaurant;
import com.app.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RestaurantDAOImpl implements RestaurantDAO {

    @Override
    public List<Restaurant> getAllRestaurant() {

        List<Restaurant> list = new ArrayList<>();
        String sql = "SELECT * FROM restaurant";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
        ) {
            while (rs.next()) {
                Restaurant r = new Restaurant();

                r.setRestaurantId(rs.getInt("restaurantId"));
                r.setName(rs.getString("name"));
                r.setDeliveryTime(rs.getInt("deliveryTime"));
                r.setAddress(rs.getString("address"));
                r.setRating(rs.getDouble("rating"));
                r.setImagePath(rs.getString("imagePath"));
                r.setCuisineType(rs.getString("cuisineType"));

                list.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
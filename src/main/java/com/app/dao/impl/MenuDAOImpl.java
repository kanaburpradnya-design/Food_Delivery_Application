package com.app.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.app.dao.MenuDAO;
import com.app.model.Menu;
import com.app.util.DBConnection;

public class MenuDAOImpl implements MenuDAO {

    @Override
    public List<Menu> getAllMenusByRestaurant(int restaurantId) {

        List<Menu> list = new ArrayList<>();

        String sql = "SELECT * FROM menu WHERE restaurantid = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, restaurantId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Menu m = new Menu();

                m.setMenuId(rs.getInt("menuid"));
                m.setRestaurantId(rs.getInt("restaurantid"));
                m.setItemName(rs.getString("itemname"));
                m.setDescription(rs.getString("description"));
                m.setPrice(rs.getDouble("price"));
                m.setImagePath(rs.getString("imagepath"));

                list.add(m);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ===================== ADDED METHODS =====================

    @Override
    public Menu getMenu(int menuId) {

        Menu menu = null;
        String sql = "SELECT * FROM menu WHERE menuid = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, menuId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                menu = new Menu();
                menu.setMenuId(rs.getInt("menuid"));
                menu.setRestaurantId(rs.getInt("restaurantid"));
                menu.setItemName(rs.getString("itemname"));
                menu.setDescription(rs.getString("description"));
                menu.setPrice(rs.getDouble("price"));
                menu.setImagePath(rs.getString("imagepath"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menu;
    }

    @Override
    public void updateMenu(Menu menu) {

        String sql = "UPDATE menu SET restaurantid = ?, itemname = ?, description = ?, "
                   + "price = ?, imagepath = ? WHERE menuid = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, menu.getRestaurantId());
            ps.setString(2, menu.getItemName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setString(5, menu.getImagePath());
            ps.setInt(6, menu.getMenuId());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteMenu(int menuId) {

        String sql = "DELETE FROM menu WHERE menuid = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, menuId);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

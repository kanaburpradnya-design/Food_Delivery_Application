package com.app.dao;

import java.util.List;
import com.app.model.Menu;

public interface MenuDAO {

    List<Menu> getAllMenusByRestaurant(int restaurantId);

	Menu getMenu(int menuId);

	void updateMenu(Menu menu);

	void deleteMenu(int menuId);

}

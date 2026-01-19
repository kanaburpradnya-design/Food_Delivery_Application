package com.app.dao;

import com.app.model.User;

public interface UserDAO {

    boolean registerUser(User user);

    User loginUser(String email, String password);
}

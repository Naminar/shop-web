package com.shop.dao;

import com.shop.beans.User;

public interface UserDAO {
    boolean register(User user);
    User findByEmail(String email);
}

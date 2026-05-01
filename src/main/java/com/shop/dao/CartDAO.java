package com.shop.dao;

import com.shop.beans.CartItem;
import java.util.List;

public interface CartDAO {
    void addOrUpdate(int userId, int productId, int quantity);
    void remove(int userId, int productId);
    void clear(int userId);
    List<CartItem> findByUser(int userId);
    int countItems(int userId);
}

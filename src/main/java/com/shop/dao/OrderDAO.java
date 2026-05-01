package com.shop.dao;

import com.shop.beans.CartItem;
import com.shop.beans.Order;
import com.shop.beans.OrderItem;
import java.util.List;

public interface OrderDAO {
    int createOrder(int userId, String address, List<CartItem> items);
    List<Order>     findByUser(int userId);
    Order           findById(int orderId);
    List<OrderItem> findItemsByOrder(int orderId);
}

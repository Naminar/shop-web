package com.shop.dao;

import com.shop.beans.Product;
import java.util.List;

public interface ProductDAO {
    List<Product> findAll();
    List<Product> findByCategory(int categoryId);
    List<Product> search(String query);
    Product findById(int id);
}

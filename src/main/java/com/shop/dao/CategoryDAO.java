package com.shop.dao;

import com.shop.beans.Category;
import java.util.List;

public interface CategoryDAO {
    List<Category> findAll();
    Category findById(int id);
}

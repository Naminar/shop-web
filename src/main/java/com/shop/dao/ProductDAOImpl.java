package com.shop.dao;

import com.shop.beans.Product;

import java.sql.*;
import java.util.*;

public class ProductDAOImpl implements ProductDAO {

    private static final String BASE_SELECT =
        "SELECT p.*, c.name AS category_name " +
        "FROM products p LEFT JOIN categories c ON p.category_id = c.id ";

    @Override
    public List<Product> findAll() {
        return query(BASE_SELECT + "ORDER BY p.name", ps -> {});
    }

    @Override
    public List<Product> findByCategory(int categoryId) {
        return query(BASE_SELECT + "WHERE p.category_id = ? ORDER BY p.name",
                     ps -> ps.setInt(1, categoryId));
    }

    @Override
    public List<Product> search(String q) {
        String like = "%" + q + "%";
        return query(BASE_SELECT + "WHERE p.name LIKE ? OR p.description LIKE ? ORDER BY p.name",
                     ps -> { ps.setString(1, like); ps.setString(2, like); });
    }

    @Override
    public Product findById(int id) {
        List<Product> list = query(BASE_SELECT + "WHERE p.id = ?",
                                   ps -> ps.setInt(1, id));
        return list.isEmpty() ? null : list.get(0);
    }

    // ── helpers ──────────────────────────────────────────────────────────────

    @FunctionalInterface
    private interface Binder {
        void bind(PreparedStatement ps) throws SQLException;
    }

    private List<Product> query(String sql, Binder binder) {
        List<Product> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            binder.bind(ps);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Product map(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setId(rs.getInt("id"));
        p.setName(rs.getString("name"));
        p.setDescription(rs.getString("description"));
        p.setPrice(rs.getDouble("price"));
        p.setStock(rs.getInt("stock"));
        p.setCategoryId(rs.getInt("category_id"));
        p.setCategoryName(rs.getString("category_name"));
        return p;
    }
}

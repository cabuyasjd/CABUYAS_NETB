package com.mycompany.cabuyasjd_web;


import com.mycompany.cabuyasjd_web.DatabaseManager;
import com.mycompany.cabuyasjd_web.Product;
import java.sql.*;
import java.util.*;

public class productdao {
    public void insert(Product product) {
        String sql = "INSERT INTO products(name, quantity, category) VALUES(?,?,?)";
        try (Connection conn = DatabaseManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, product.getName());
            pstmt.setInt(2, product.getQuantity());
            pstmt.setString(3, product.getCategory());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Product> findAll() {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products";
        try (Connection conn = DatabaseManager.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Product p = new Product(rs.getString("name"),
                                        rs.getInt("quantity"),
                                        rs.getString("category"));
                p.setId(rs.getInt("id"));
                products.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return products;
    }
}

package data.impl;

import data.dao.CategoryDao;
import data.dao.Database;
import data.dao.ProductDao;
import data.driver.MySQLDriver;
import java.util.ArrayList;
import java.util.List;
import model.Product;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class ProductImpl implements ProductDao {

    Connection con = MySQLDriver.getConnection();

    @Override
    public List<Product> findAll() {
        List<Product> listProduct = new ArrayList<>();
        try {

            String sql = "SELECT * FROM products";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String image = rs.getString("image");
                double price = rs.getDouble("price");
                int quantity = rs.getInt("quantity");
                boolean status = rs.getBoolean("status");
                int categoryId = rs.getInt("id_category");

                listProduct.add(new Product(id, name, image, price, quantity, status, categoryId));
            }
        } catch (SQLException ex) {
            Logger.getLogger(CategoryImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProduct;
    }

    @Override
    public List<Product> findByCategory(int categoryId) {
        List<Product> listProduct = new ArrayList<>();
        try {
            String sql = "SELECT * FROM products WHERE id_category = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String image = rs.getString("image");
                double price = rs.getDouble("price");
                int quantity = rs.getInt("quantity");
                boolean status = rs.getBoolean("status");
                int cateId = rs.getInt("id_category");

                listProduct.add(new Product(id, name, image, price, quantity, status, cateId));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProduct;
    }

    @Override
    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products";

        try (PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String image = rs.getString("image");
                double price = rs.getDouble("price");
                int quantity = rs.getInt("quantity");
                boolean status = rs.getBoolean("status");
                int categoryId = rs.getInt("id_category");

                // Dùng constructor đầy đủ trong Product
                Product p = new Product(id, name, image, price, quantity, status, categoryId);
                list.add(p);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public Product findById(int id) {
        Product product = null;
        String sql = "SELECT * FROM products WHERE id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int productId = rs.getInt("id");
                    String name = rs.getString("name");
                    String image = rs.getString("image");
                    double price = rs.getDouble("price");
                    int quantity = rs.getInt("quantity");
                    boolean status = rs.getBoolean("status");
                    int categoryId = rs.getInt("id_category");

                    product = new Product(productId, name, image, price, quantity, status, categoryId);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return product;
    }


    @Override
public List<Product> searchByName(String keyword) {
    List<Product> list = new ArrayList<>();
    String sql = "SELECT * FROM products WHERE name LIKE ?";

    try (PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, "%" + keyword + "%");

        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String image = rs.getString("image");
                double price = rs.getDouble("price");
                int quantity = rs.getInt("quantity");
                boolean status = rs.getBoolean("status");
                int categoryId = rs.getInt("id_category");

                Product product = new Product(id, name, image, price, quantity, status, categoryId);
                list.add(product);
            }
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return list;
}


    @Override
    public boolean insert(String name) {
        return true;
    }

    @Override
    public boolean update(int id, String name) {
        return true;
    }

    @Override
    public boolean delete(int id) {
        return true;
    }

}

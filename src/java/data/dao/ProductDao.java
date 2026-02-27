package data.dao;

import java.util.List;
import model.Category;
import model.Product;

public interface ProductDao {

    public List<Product> findAll();

    List<Product> findByCategory(int categoryId);

    List<Product> getAllProducts();

    Product findById(int id);

    List<Product> searchByName(String keyword);

    public boolean insert(String name);

    public boolean update(int id, String name);

    public boolean delete(int id);
}

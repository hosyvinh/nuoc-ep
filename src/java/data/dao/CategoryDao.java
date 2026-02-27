package data.dao;

import java.util.List;
import model.Category;

public interface CategoryDao {
    public List<Category> findAll();
   
    public boolean insert(String name);
    public boolean update(int id, String name);
    public boolean delete(int id);
}

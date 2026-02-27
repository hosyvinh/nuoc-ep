package data.dao;

import data.impl.CategoryImpl;
import data.impl.ProductImpl;
import data.impl.UserImpl;

public class Database {
    public static CategoryDao getCategoryDao() {
        return new CategoryImpl();
    }
    
    public static ProductDao getProductDao() {
        return new ProductImpl();
    }
    
    public static UserDao getUserDao() {
        return new UserImpl();
    }
}

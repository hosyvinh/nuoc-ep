/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.CategoryDao;
import data.driver.MySQLDriver;
import java.util.ArrayList;
import java.util.List;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Category;

/**
 *
 * @author nhatt
 */
public class CategoryImpl implements CategoryDao {
    Connection con = MySQLDriver.getConnection();
    
    @Override
    public List<Category> findAll() {
        List<Category> listCate = new ArrayList<>();
        try {
            
            String sql = "SELECT * FROM Categories";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                
                listCate.add(new Category(id, name));
            }
        } catch (SQLException ex) {
            Logger.getLogger(CategoryImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listCate;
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

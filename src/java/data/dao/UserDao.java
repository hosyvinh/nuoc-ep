/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import java.util.List;
import model.User;

public interface UserDao {
    public User find(String emailphone, String password);
    public void insertUser(String name, String email, String phone, String password);
    List<User> getAllUsers();
}

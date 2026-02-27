/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.Category;
import model.Product;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("title", "Home Page");

        // Lấy danh sách category
        List<Category> listCate = Database.getCategoryDao().findAll();
        request.setAttribute("listCate", listCate);

        // Lấy id_category trên URL (nếu có)
        String id_category_raw = request.getParameter("id_category");

        // Lấy từ khóa tìm kiếm (nếu có)
        String keyword = request.getParameter("keyword");

        List<Product> listProduct;

        if (keyword != null && !keyword.trim().isEmpty()) {
            // Nếu có từ khóa → tìm kiếm theo tên sản phẩm
            listProduct = Database.getProductDao().searchByName(keyword.trim());
            request.setAttribute("keyword", keyword);
            request.setAttribute("id_category", null);
        } else if (id_category_raw != null) {
            try {
                int id_category = Integer.parseInt(id_category_raw);
                // lọc theo danh mục
                listProduct = Database.getProductDao().findByCategory(id_category);
                request.setAttribute("id_category", id_category);
            } catch (NumberFormatException e) {
                // nếu id_category không hợp lệ thì lấy toàn bộ
                listProduct = Database.getProductDao().findAll();
                request.setAttribute("id_category", null);
            }
        } else {
            // nếu không chọn category → lấy toàn bộ
            listProduct = Database.getProductDao().findAll();
            request.setAttribute("id_category", null);
        }

        // đưa danh sách sản phẩm ra view
        request.setAttribute("listProduct", listProduct);

        // Forward về JSP
        request.getRequestDispatcher("./Views/home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

}

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.ProductDao;
import data.impl.ProductImpl;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.CartItem;
import model.Product;

/**
 *
 * @author Admin
 */
@WebServlet(name = "CartServlet", urlPatterns = {"/Cart"})
public class CartServlet extends HttpServlet {

    private ProductDao productDao = new ProductImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        // Lấy giỏ hàng từ session
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        // Tính tổng số lượng
        int cartSize = 0;
        for (CartItem item : cart) {
            cartSize += item.getQuantity();
        }

        session.setAttribute("cart", cart);
        session.setAttribute("cartSize", cartSize);

        // Forward sang trang giỏ hàng
        request.getRequestDispatcher("./Views/Cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        // Lấy giỏ hàng từ session
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = 1; // mặc định 1
            String qParam = request.getParameter("quantity");
            if (qParam != null) {
                quantity = Integer.parseInt(qParam);
            }

            Product product = productDao.findById(productId);

            boolean found = false;
            for (CartItem item : cart) {
                if (item.getProduct().getId() == productId) {
                    item.setQuantity(item.getQuantity() + quantity);
                    found = true;
                    break;
                }
            }

            if (!found) {
                cart.add(new CartItem(product, quantity));
            }
        } else if ("update".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            for (CartItem item : cart) {
                if (item.getProduct().getId() == productId) {
                    item.setQuantity(quantity);
                    break;
                }
            }
        } else if ("remove".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            cart.removeIf(item -> item.getProduct().getId() == productId);
        }

        // Tính tổng số lượng
        int cartSize = 0;
        for (CartItem item : cart) {
            cartSize += item.getQuantity();
        }

        session.setAttribute("cart", cart);
        session.setAttribute("cartSize", cartSize);

        // 👉 Điều hướng theo action
        if ("add".equals(action)) {
            // Sau khi thêm thì quay lại home để tiếp tục mua
            response.sendRedirect("home");
        } else {
            // Update hoặc remove thì vẫn ở trang giỏ hàng
            response.sendRedirect("Cart");
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet quản lý giỏ hàng";
    }

}

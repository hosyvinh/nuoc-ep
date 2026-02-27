/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.UserDao;
import data.impl.UserImpl;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

/**
 *
 * @author Admin
 */
@WebServlet(name = "LoginServlet", urlPatterns = {"/Login"})
public class LoginServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet LoginServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet LoginServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            // Chưa đăng nhập
            request.setAttribute("login_err", "Bạn cần đăng nhập để truy cập trang admin!");
            request.getRequestDispatcher("./Views/Login.jsp").forward(request, response);
            return;
        }

        if (!"admin".equalsIgnoreCase(user.getRole())) {
            // Không phải admin
            request.setAttribute("login_err", "Bạn chưa đủ thẩm quyền để truy cập trang admin!");
            request.getRequestDispatcher("./Views/Login.jsp").forward(request, response);
            return;
        }

        // Nếu là admin thì cho vào trang quản trị
        request.getRequestDispatcher("./Views/Admin.jsp").forward(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Lấy dữ liệu từ form
        String emailphone = request.getParameter("emailphone");
        String password = request.getParameter("password");

        // Gọi UserDao để kiểm tra
        UserDao userDao = new UserImpl();
        User user = userDao.find(emailphone, password);

        if (user != null) {
            // Lưu session
            request.getSession().setAttribute("user", user);

            // Phân quyền
            if ("admin".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/Admin");
            } else if ("user".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/home");
            } else {
                // Trường hợp role không hợp lệ
                request.setAttribute("login_err", "Your account does not have a valid role!");
                request.getRequestDispatcher("/Views/Login.jsp").forward(request, response);
            }
        } else {
            // Sai tài khoản/mật khẩu
            request.setAttribute("login_err", "Email/Phone or Password is incorrect!");
            request.getRequestDispatcher("/Views/Login.jsp").forward(request, response);
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            display: flex;
        }
        .sidebar {
            width: 250px;
            background: #343a40;
            color: #fff;
            padding: 20px;
        }
        .sidebar a {
            color: #fff;
            text-decoration: none;
            display: block;
            padding: 10px;
            border-radius: 8px;
        }
        .sidebar a:hover {
            background: #495057;
        }
        .content {
            flex: 1;
            padding: 20px;
            background: #f8f9fa;
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <h3 class="mb-4">Admin Panel</h3>
        <a href="${pageContext.request.contextPath}/Admin">Dashboard</a>
        <a href="${pageContext.request.contextPath}/AdminUser">Quản lý người dùng</a>
        <hr>
        <a href="${pageContext.request.contextPath}/Logout" class="text-danger">Đăng xuất</a>
    </div>

    <!-- Content -->
    <div class="content">
        <h1 class="mb-4">Chào mừng đến trang quản trị!</h1>

        <!-- Thống kê -->
        <div class="row">
            <div class="col-md-4">
                <div class="card shadow-sm p-3 mb-4 rounded-3">
                    <h5>Tổng sản phẩm</h5>
                    <p class="fs-3 text-primary">${fn:length(products)}</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm p-3 mb-4 rounded-3">
                    <h5>Người dùng</h5>
                    <p class="fs-3 text-success">${fn:length(users)}</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm p-3 mb-4 rounded-3">
                    <h5>Đơn hàng</h5>
                    <p class="fs-3 text-warning">0</p> <!-- chưa có OrderDao -->
                </div>
            </div>
        </div>

        <!-- Danh sách sản phẩm -->
        <div class="card shadow-sm p-4 rounded-3">
            <h4>Danh sách sản phẩm</h4>
            <table class="table table-striped mt-3">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Tên sản phẩm</th>
                        <th>Giá</th>
                        <th>Tồn kho</th>
                        <th>Trạng thái</th>
                        <th>Danh mục</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${products}" varStatus="loop">
                        <tr>
                            <td>${loop.index + 1}</td>
                            <td>${p.name}</td>
                            <td>${p.price} đ</td>
                            <td>${p.quantity}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${p.status}">
                                        <span class="badge bg-success">Còn hàng</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger">Hết hàng</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>${p.categoryId}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>

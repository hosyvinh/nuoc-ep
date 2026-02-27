<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Giỏ hàng</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f9f9f9;
            margin: 20px;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        table th, table td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        table th {
            background: #007bff;
            color: white;
        }
        table tr:hover {
            background: #f1f1f1;
        }
        button {
            padding: 6px 12px;
            background: #dc3545;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            opacity: 0.8;
        }
        .update-btn {
            background: #28a745;
        }
        .summary {
            width: 80%;
            margin: 20px auto;
            font-size: 18px;
            text-align: right;
        }
        a {
            display: block;
            text-align: center;
            margin-top: 20px;
            text-decoration: none;
            color: #007bff;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h1>🛒 Giỏ hàng của bạn</h1>

    <c:if test="${empty sessionScope.cart}">
        <p style="text-align:center; color: gray;">Chưa có sản phẩm nào trong giỏ.</p>
    </c:if>

    <c:if test="${not empty sessionScope.cart}">
        <c:set var="totalMoney" value="0" scope="page"/>

        <table>
            <tr>
                <th>Tên sản phẩm</th>
                <th>Giá</th>
                <th>Số lượng</th>
                <th>Tổng</th>
                <th>Hành động</th>
            </tr>
            <c:forEach var="item" items="${sessionScope.cart}">
                <tr>
                    <td>${item.product.name}</td>
                    <td>
                        <fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                    </td>
                    <td>
                        <form action="Cart" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="update"/>
                            <input type="hidden" name="productId" value="${item.product.id}"/>
                            <input type="number" name="quantity" value="${item.quantity}" min="1" style="width:60px; padding:5px;"/>
                            <button type="submit" class="update-btn">Cập nhật</button>
                        </form>
                    </td>
                    <td>
                        <fmt:formatNumber value="${item.product.price * item.quantity}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                    </td>
                    <td>
                        <form action="Cart" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="remove"/>
                            <input type="hidden" name="productId" value="${item.product.id}"/>
                            <button type="submit">Xóa</button>
                        </form>
                    </td>
                </tr>
                <c:set var="totalMoney" value="${totalMoney + (item.product.price * item.quantity)}" scope="page"/>
            </c:forEach>
        </table>

        <div class="summary">
            <p><b>Tổng số sản phẩm:</b> ${sessionScope.cartSize}</p>
            <p><b>Tổng số tiền:</b> 
                <fmt:formatNumber value="${totalMoney}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
            </p>
        </div>
    </c:if>

    <a href="home">← Quay về trang chủ</a>
</body>
</html>

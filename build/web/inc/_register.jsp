<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8" />
        <title>Register</title>



        <!-- Bootstrap (dùng file local trong dự án) -->
        <link rel="stylesheet" href="${ctx}/Assets/css/bootstrap.min.css" />
        <script defer src="${ctx}/Assets/js/bootstrap.bundle.min.js"></script>

        <style>
            html, body {
                height: 100%;
            }
            /* Ảnh nền phía sau: dùng ảnh trong Assets/images */
            .auth-bg {
                position: fixed;
                inset: 0;
                background: url('${ctx}/Assets/images/login.png') center/cover no-repeat;
                filter: blur(6px) brightness(75%);
                z-index: -1;
            }
            .auth-card {
                max-width: 520px;
                width: 100%;
                background: rgba(255,255,255,0.9);
                border-radius: 16px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.15);
                padding: 28px;
            }
        </style>
    </head>
    <body>
        <div class="auth-bg"></div>
        <!-- Thông báo -->
        <c:if test="${not empty success}">
            <div class="alert alert-success text-center" role="alert">
                ${success}
            </div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger text-center" role="alert">
                ${error}
            </div>
        </c:if>
        <section class="vh-100 d-flex align-items-center justify-content-center">
            <div class="auth-card">
                <h2 class="text-center fw-bold mb-4">Sign Up</h2>

                <form action="${ctx}/Register" method="post" novalidate>
                    <div class="mb-3">
                        <label for="name" class="form-label">Your Name</label>
                        <input type="text" class="form-control form-control-lg" id="name" name="name" required>
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label">Your Email</label>
                        <input type="email" class="form-control form-control-lg" id="email" name="email" required>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">Your Phone</label>
                        <input type="tel" class="form-control form-control-lg" id="phone" name="phone" required>
                    </div>

                    <div class="mb-3">
                        <label for="password" class="form-label">Password</label>
                        <input type="password" class="form-control form-control-lg" id="password" name="password" required>
                    </div>

                    <div class="mb-3">
                        <label for="repeatPassword" class="form-label">Repeat Password</label>
                        <input type="password" class="form-control form-control-lg" id="repeatPassword" name="repeatPassword" required>
                    </div>
                    <c:if test="${not empty success}">
                        <p class="text-success">${success}</p>
                    </c:if>
                    <c:if test="${not empty error}">
                        <p class="text-danger">${error}</p>
                    </c:if>

                    <button type="submit" class="btn btn-primary btn-lg w-100">Register</button>

                    <p class="text-center mt-3 mb-0">
                        Already have an account?
                        <a href="${ctx}/Login" class="link-danger">Login here</a>
                    </p>

                </form>
            </div>
        </section>
    </body>
</html>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<section class="vh-100 d-flex align-items-center justify-content-center position-relative">
    <!-- Background image -->
    <div class="bg-image"></div>

    <!-- Login form -->
    <div class="card shadow-lg p-5 rounded-4 position-absolute"
         style="max-width: 450px; width: 100%; background: rgba(255,255,255,0.92);">
        <form action="Login" method="post">
            <h1 class="text-center mb-4">Login</h1>
            <div class="text-danger text-center mb-3">${login_err}</div>

            <!-- Email input -->
            <div class="form-outline mb-4">
                <input type="text" name="emailphone" class="form-control form-control-lg"
                       placeholder="Enter a valid email or phone number" required />
            </div>

            <!-- Password input -->
            <div class="form-outline mb-3">
                <input type="password" name="password" class="form-control form-control-lg"
                       placeholder="Enter password" required />
            </div>

            <!-- Options -->
            <div class="d-flex justify-content-between align-items-center mb-3">
                <div class="form-check">
                    <input class="form-check-input me-2" type="checkbox" id="rememberMe" />
                    <label class="form-check-label" for="rememberMe">Remember me</label>
                </div>
                <a href="#!" class="text-body">Forgot password?</a>
            </div>
            <c:if test="${not empty login_err}">
                <div>${login_err}</div>
            </c:if>

            <!-- Submit -->
            <div class="text-center">
                <button type="submit" class="btn btn-primary btn-lg w-100">
                    Login
                </button>
                <p class="small fw-bold mt-3 mb-0">
                    Don't have an account?
                    <a href="${pageContext.request.contextPath}/Views/Register.jsp" class="link-danger">Register</a>
                </p>
            </div>
        </form>
       

    </div>
</section>

<style>
    .bg-image {
        background: url('${pageContext.request.contextPath}/Assets/images/login.png') center/cover no-repeat;
        filter: blur(5px) brightness(70%);
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        z-index: -1;
    }
</style>

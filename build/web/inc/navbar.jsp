<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- navbar -->
<nav class="navbar navbar-expand-lg bg-body-tertiary">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">
            <img src="Assets/icon/logo.png" width="70" height="70"/>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
                data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" 
                aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0" style="margin: 0 auto">
                <li class="nav-item">
                    <a class="nav-link active" aria-current="page" href="home">Home</a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" 
                       data-bs-toggle="dropdown" aria-expanded="false">
                        Category
                    </a>
                    <ul class="dropdown-menu">
                        <c:forEach var="cate" items="${listCate}">
                            <li>
                                <a class="dropdown-item" href="./home?id_category=${cate.id}">
                                    ${cate.name}
                                </a>
                            </li>
                        </c:forEach>
                    </ul>
                </li>
                <c:if test="${user == null}">
                    <li class="nav-item">
                        <a class="nav-link" href="Login">Login</a>
                    </li>
                </c:if>
                <c:if test="${user != null}">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" 
                           data-bs-toggle="dropdown" aria-expanded="false">
                            Hi, ${user.splitName(user.getName())}
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="Logout">Logout</a></li>
                        </ul>
                    </li>
                </c:if>    
                <li class="nav-item">
                    <a class="nav-link" href="Cart">
                        <img src="Assets/icon/cart.png" width="30" height="30"/>
                        <i>${cart.size()}</i>
                    </a>
                </li>
            </ul>

            <!-- Search form -->
            <form class="d-flex" role="search" action="home" method="get">
                <input class="form-control me-2" type="search" 
                       name="keyword" placeholder="Search" 
                       value="${keyword != null ? keyword : ''}" 
                       aria-label="Search"/>
                <button class="btn btn-outline-success" type="submit">Search</button>
            </form>
        </div>
    </div>
</nav>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- products -->
<c:if test="${id_category == null}">
    <c:forEach var="cate" items="${listCate}">
        <section>
            <div class="container my-5">
                <header class="mb-4">
                    <h3>${cate.name}</h3>
                </header>
                <div class="row">
                    <c:set var="found" value="false" />
                    <c:forEach var="product" items="${listProduct}">
                        <c:if test="${cate.id == product.categoryId}">
                            <c:set var="found" value="true" />
                            <div class="col-lg-3 col-md-6 d-flex">
                                <div class="card w-100 my-2 shadow-2-strong">
                                    <img src="Assets/images/${product.image}"
                                         class="card-img-top" style="aspect-ratio: 1/1"/>

                                    <div class="card-body d-flex flex-column">
                                        <h5 class="card-type">${product.name}</h5>
                                        <p class="card-text">Giá: ${product.price} VNĐ</p>
                                        <p class="card-text">Số lượng: ${product.quantity}</p>

                                        <div class="card-footer d-flex align-items-end pt-3 px-0 pb-0 mt-auto">
                                            <c:choose>
                                                <c:when test="${user == null}">
                                                    <a href="login" class="btn btn-primary shadow-0 me-1">Add to cart</a>
                                                </c:when>
                                                <c:otherwise>
                                                    <form action="Cart" method="post" style="display:inline;">
                                                        <input type="hidden" name="action" value="add"/>
                                                        <input type="hidden" name="productId" value="${product.id}"/>
                                                        <input type="hidden" name="quantity" value="1"/>
                                                        <button type="submit" class="btn btn-primary shadow-0 me-1">Add to cart</button>
                                                    </form>
                                                </c:otherwise>
                                            </c:choose>
                                            <a href="#" class="btn btn-light border px-2 pt-2 icon-hover">
                                                <img src="${pageContext.request.contextPath}/Assets/icon/heart.png" width="25" height="25"/>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>

                    <!-- Nếu không có sản phẩm -->
                    <c:if test="${found == false}">
                        <p class="text-center text-danger my-3">Không tìm thấy sản phẩm nào trong danh mục này.</p>
                    </c:if>
                </div>
            </div>
        </section>
    </c:forEach>
</c:if>    

<c:if test="${id_category != null}">
    <c:forEach var="cate" items="${listCate}">
        <c:if test="${cate.id == id_category}">
            <section>
                <div class="container my-5">
                    <header class="mb-4">
                        <h3>${cate.name}</h3>
                    </header>
                    <div class="row">
                        <c:set var="found" value="false" />
                        <c:forEach var="product" items="${listProduct}">
                            <c:if test="${product.categoryId == id_category}">
                                <c:set var="found" value="true" />
                                <div class="col-lg-3 col-md-6 d-flex">
                                    <div class="card w-100 my-2 shadow-2-strong">
                                        <img src="Assets/images/${product.image}"
                                             class="card-img-top" style="aspect-ratio: 1/1"/>
                                        <div class="card-body d-flex flex-column">
                                            <h5 class="card-type">${product.name}</h5>
                                            <p class="card-text">Giá: ${product.price} VNĐ</p>
                                            <p class="card-text">Số lượng: ${product.quantity}</p>

                                            <div class="card-footer d-flex align-items-end pt-3 px-0 pb-0 mt-auto">
                                                <c:choose>
                                                    <c:when test="${user == null}">
                                                        <a href="login" class="btn btn-primary shadow-0 me-1">Add to cart</a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <form action="Cart" method="post" style="display:inline;">
                                                            <input type="hidden" name="action" value="add"/>
                                                            <input type="hidden" name="productId" value="${product.id}"/>
                                                            <input type="hidden" name="quantity" value="1"/>
                                                            <button type="submit" class="btn btn-primary shadow-0 me-1">Add to cart</button>
                                                        </form>
                                                    </c:otherwise>
                                                </c:choose>
                                                <a href="#" class="btn btn-light border px-2 pt-2 icon-hover">
                                                    <img src="${pageContext.request.contextPath}/Assets/icon/heart.png" width="25" height="25"/>
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>

                        <!-- Nếu không có sản phẩm -->
                        <c:if test="${found == false}">
                            <p class="text-center text-danger my-3">Không tìm thấy sản phẩm nào trong danh mục này.</p>
                        </c:if>
                    </div>
                </div>
            </section>
        </c:if>        
    </c:forEach>
</c:if>    
<!-- products -->
 
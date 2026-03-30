<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Search Results - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
    <style>
        .search-area { background-color: #f8fafc; border-radius: 12px; border: 1px solid #e2e8f0; }
        .product-card { transition: transform 0.3s; border: none; border-radius: 12px; overflow: hidden; height: 100%; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1); }
        .product-card:hover { transform: translateY(-5px); box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1); }
        .card-img-top { height: 180px; object-fit: cover; }
        .price-tag { color: #4f46e5; font-size: 1.1rem; font-weight: 700; }
        .pagination .page-link { color: #4f46e5; border-radius: 8px; margin: 0 4px; border: 1px solid #e2e8f0; }
        .pagination .page-item.active .page-link { background-color: #4f46e5; border-color: #4f46e5; }
    </style>
</head>
<body>

<jsp:include page="navbar.jsp"/>

<div class="container mb-5">
    <div class="search-area p-4 mb-5 shadow-sm">
        <h4 class="mb-4 text-center">Find Your Products</h4>
        <form action="search" method="GET" class="form-row align-items-end justify-content-center">
            <div class="form-group col-md-5">
                <label>Product Name</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text bg-white"><i class="fas fa-search text-muted"></i></span>
                    </div>
                    <input type="text" name="query" class="form-control" placeholder="Search by name..." value="${query}">
                </div>
            </div>
            <div class="form-group col-md-3">
                <label>Category</label>
                <select name="category" class="form-control">
                    <option value="0">All Categories</option>
                    <c:forEach var="category" items="${globalCategories}">
                        <option value="${category.id}" ${selectedCategory == category.id ? 'selected' : ''}>${category.name}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group col-md-2">
                <button type="submit" class="btn btn-primary btn-block px-4 py-2 font-weight-bold">Apply Filters</button>
            </div>
        </form>
    </div>

    <div class="row">
        <c:choose>
            <c:when test="${not empty products}">
                <c:forEach var="product" items="${products}">
                    <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                        <div class="card product-card">
                            <img src="${not empty product.image ? product.image : 'https://via.placeholder.com/300x200?text=No+Image'}" 
                                 class="card-img-top" alt="${product.name}">
                            <div class="card-body d-flex flex-column">
                                <h6 class="card-title text-truncate" title="${product.name}">${product.name}</h6>
                                <p class="card-text text-muted small flex-grow-1">${product.description}</p>
                                <div class="d-flex justify-content-between align-items-center mt-3">
                                    <span class="price-tag">$<fmt:formatNumber value="${product.price}" minFractionDigits="2"/></span>
                                    <a href="cart?action=add&id=${product.id}" class="btn btn-outline-primary btn-sm rounded-pill"><i class="fas fa-cart-plus"></i> Add</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="col-12 text-center py-5">
                    <img src="https://cdni.iconscout.com/illustration/premium/thumb/no-product-found-8290613-6632121.png" width="200" alt="No product">
                    <h5 class="mt-4 text-muted">No products found matching your search.</h5>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Pagination -->
    <c:if test="${totalPages > 1}">
        <nav class="mt-5">
            <ul class="pagination justify-content-center">
                <li class="page-item ${currentPage <= 1 ? 'disabled' : ''}">
                    <a class="page-link" href="search?query=${query}&category=${selectedCategory}&page=${currentPage - 1}"><i class="fas fa-chevron-left"></i> Previous</a>
                </li>
                <c:forEach var="i" begin="1" end="${totalPages}">
                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                        <a class="page-link" href="search?query=${query}&category=${selectedCategory}&page=${i}">${i}</a>
                    </li>
                </c:forEach>
                <li class="page-item ${currentPage >= totalPages ? 'disabled' : ''}">
                    <a class="page-link" href="search?query=${query}&category=${selectedCategory}&page=${currentPage + 1}">Next <i class="fas fa-chevron-right"></i></a>
                </li>
            </ul>
        </nav>
    </c:if>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>

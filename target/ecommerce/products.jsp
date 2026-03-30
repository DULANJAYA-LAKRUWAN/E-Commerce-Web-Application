<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Products - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
    <style>
        .product-card { transition: transform 0.3s; border: none; border-radius: 12px; overflow: hidden; height: 100%; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1); }
        .product-card:hover { transform: translateY(-5px); box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1); }
        .card-img-top { height: 200px; object-fit: cover; }
        .price-tag { color: #4f46e5; font-size: 1.25rem; font-weight: 700; }
        .btn-add-cart { border-radius: 20px; font-weight: 600; padding: 0.5rem 1.5rem; }
    </style>
</head>
<body>

<jsp:include page="navbar.jsp"/>

<div class="container mb-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Our Products</h2>
        <a href="search" class="btn btn-outline-primary btn-sm rounded-pill"><i class="fas fa-search mr-1"></i> Advanced Search</a>
    </div>

    <c:if test="${not empty param.error}">
        <div class="alert alert-danger">${param.error}</div>
    </c:if>

    <div class="row">
        <c:forEach var="product" items="${products}">
            <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                <div class="card product-card">
                    <img src="${not empty product.image ? product.image : 'https://via.placeholder.com/300x200?text=No+Image'}" 
                         class="card-img-top" alt="${product.name}">
                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title text-truncate" title="${product.name}">${product.name}</h5>
                        <p class="card-text text-muted small flex-grow-1">${product.description}</p>
                        <div class="d-flex justify-content-between align-items-center mt-3">
                            <span class="price-tag">$<fmt:formatNumber value="${product.price}" minFractionDigits="2"/></span>
                            <a href="cart?action=add&id=${product.id}" class="btn btn-primary btn-add-cart shadow-sm">
                                <i class="fas fa-cart-plus"></i> Add
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>

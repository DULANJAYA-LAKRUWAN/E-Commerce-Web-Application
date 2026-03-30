<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="includes/header.jsp" %>

<div class="card shadow border-0 mt-4 rounded-3 p-4">
    <div class="row g-0">
        <div class="col-md-5 text-center p-4">
            <img src="https://via.placeholder.com/400x400.png?text=${product.name}" class="img-fluid rounded" alt="${product.name}">
        </div>
        <div class="col-md-7">
            <div class="card-body pl-4">
                <nav aria-label="breadcrumb">
                  <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="products">Products</a></li>
                    <li class="breadcrumb-item active" aria-current="page">${product.category.name}</li>
                  </ol>
                </nav>
                <h2 class="card-title fw-bold mb-3">${product.name}</h2>
                <h4 class="text-success mb-4">$${product.price}</h4>
                <p class="card-text text-muted lh-lg">${product.description}</p>
                <div class="d-flex align-items-center mt-4">
                    <a href="cart?action=add&id=${product.id}" class="btn btn-primary btn-lg rounded-pill px-4 shadow-sm">
                        <i class="fas fa-cart-plus me-2"></i> Add to Cart
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>

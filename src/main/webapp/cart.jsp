<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
    <style>
        .cart-item-card { background-color: #fff; border-radius: 12px; border: 1px solid #e2e8f0; overflow: hidden; margin-bottom: 1rem; transition: transform 0.2s; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1); }
        .item-image { width: 80px; height: 80px; object-fit: cover; border-radius: 8px; }
        .quantity-input { width: 60px; text-align: center; border-radius: 4px; border: 1px solid #cbd5e1; }
        .summary-card { background-color: #fff; border-radius: 12px; border: 1px solid #e2e8f0; padding: 1.5rem; position: sticky; top: 1rem; box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1); }
        .btn-checkout { background-color: #4f46e5; border-radius: 8px; font-weight: 700; padding: 0.75rem 1.5rem; }
    </style>
</head>
<body>

<jsp:include page="navbar.jsp"/>

<div class="container mb-5">
    <h2 class="mb-4"><i class="fas fa-shopping-bag mr-2"></i> Your Shopping Cart</h2>

    <c:choose>
        <c:when test="${not empty cart.items}">
            <div class="row">
                <div class="col-lg-8">
                    <c:forEach var="item" items="${cart.items}">
                        <div class="cart-item-card p-3 shadow-sm">
                            <div class="row align-items-center">
                                <div class="col-auto">
                                    <img src="${not empty item.product.image ? item.product.image : 'https://via.placeholder.com/80?text=No+Image'}" 
                                         class="item-image" alt="${item.product.name}">
                                </div>
                                <div class="col">
                                    <h6 class="mb-1 text-truncate">${item.product.name}</h6>
                                    <div class="text-primary font-weight-bold">
                                        Rs. <fmt:formatNumber value="${item.product.price}" minFractionDigits="2"/>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <form action="cart" method="GET" class="d-flex align-items-center">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="id" value="${item.product.id}">
                                        <input type="number" name="quantity" value="${item.quantity}" min="1" class="quantity-input mr-2">
                                        <button type="submit" class="btn btn-outline-secondary btn-sm rounded-circle p-1"><i class="fas fa-sync-alt"></i></button>
                                    </form>
                                </div>
                                <div class="col-md-2 text-right">
                                    <div class="h6 mb-0">Rs. <fmt:formatNumber value="${item.product.price * item.quantity}" minFractionDigits="2"/></div>
                                </div>
                                <div class="col-auto">
                                    <a href="cart?action=remove&id=${item.product.id}" class="text-danger"><i class="fas fa-trash-alt"></i></a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    <div class="text-right mt-3">
                        <a href="products" class="btn btn-link text-muted font-weight-bold"><i class="fas fa-arrow-left mr-1"></i> Continue Shopping</a>
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="summary-card shadow-sm">
                        <h5 class="mb-4">Order Summary</h5>
                        <div class="d-flex justify-content-between mb-2">
                            <span>Subtotal</span>
                            <span>Rs. <fmt:formatNumber value="${cart.totalValue}" minFractionDigits="2"/></span>
                        </div>
                        <div class="d-flex justify-content-between mb-4">
                            <span>Shipping</span>
                            <span class="text-success font-weight-bold">FREE</span>
                        </div>
                        <hr>
                        <div class="d-flex justify-content-between mb-5 h4">
                            <span>Total</span>
                            <span class="font-weight-bold text-primary">Rs. <fmt:formatNumber value="${cart.totalValue}" minFractionDigits="2"/></span>
                        </div>
                        <a href="checkout" class="btn btn-primary btn-block btn-checkout shadow text-white font-weight-bold">Proceed to Checkout</a>
                    </div>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <div class="text-center py-5">
                <img src="https://cdni.iconscout.com/illustration/premium/thumb/empty-cart-5521508-4610092.png" width="300" alt="Empty Cart">
                <h4 class="mt-4 text-muted">Your cart is feeling a bit lonely.</h4>
                <a href="products" class="btn btn-primary mt-3 px-5 py-2 font-weight-bold rounded-pill shadow">Explore Products</a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>

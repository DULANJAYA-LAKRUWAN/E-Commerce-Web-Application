<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
    <style>
        .checkout-card { border-radius: 12px; border: 1px solid #e2e8f0; padding: 2.5rem; box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1); }
        .btn-confirm { background-color: #10b981; border: none; font-weight: 700; padding: 1rem 2rem; border-radius: 12px; transition: transform 0.2s; }
        .btn-confirm:hover { transform: translateY(-2px); background-color: #059669; }
        .total-badge { font-size: 1.5rem; padding: 0.5rem 1.5rem; border-radius: 12px; background-color: #f0fdf4; color: #166534; }
    </style>
</head>
<body>

<jsp:include page="navbar.jsp"/>

<div class="container mb-5">
    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card checkout-card shadow-sm">
                <h3 class="text-center mb-5"><i class="fas fa-credit-card mr-2 text-primary"></i> Finalize Your Order</h3>
                
                <h6 class="text-uppercase text-muted font-weight-bold mb-3">Shipping To:</h6>
                <div class="media mb-5 pb-4 border-bottom">
                    <div class="bg-light rounded-circle p-3 mr-3 shadow-sm">
                        <i class="fas fa-user-circle fa-2x text-muted"></i>
                    </div>
                    <div class="media-body">
                        <h5 class="mb-0 font-weight-bold">${user.name}</h5>
                        <p class="text-muted mb-0 small">${user.email}</p>
                    </div>
                </div>

                <h6 class="text-uppercase text-muted font-weight-bold mb-3">Order Summary:</h6>
                <div class="mb-5">
                    <c:forEach var="item" items="${cart.items}">
                        <div class="d-flex justify-content-between mb-2 small">
                            <span>${item.product.name} <span class="text-muted">x ${item.quantity}</span></span>
                            <span class="font-weight-bold">Rs. <fmt:formatNumber value="${item.totalPrice}" minFractionDigits="2"/></span>
                        </div>
                    </c:forEach>
                    <div class="d-flex justify-content-between align-items-center mt-4">
                        <span class="h5 mb-0">Order Total</span>
                        <span class="total-badge font-weight-bold">Rs. <fmt:formatNumber value="${cart.totalValue}" minFractionDigits="2"/></span>
                    </div>
                </div>

                <form action="checkout" method="POST">
                    <div class="form-group mb-5">
                        <label class="font-weight-bold">Payment Method</label>
                        <select class="form-control rounded-pill bg-light border-0">
                            <option>Cash on Delivery</option>
                            <option disabled>Credit/Debit Card (Coming Soon)</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-success btn-block btn-confirm shadow-lg text-white">
                        <i class="fas fa-check-circle mr-2"></i> PLACE ORDER NOW
                    </button>
                    <p class="text-center mt-3 mb-0 small text-muted font-italic">Secure checkout provided by E-SHOP</p>
                </form>
            </div>
            <div class="text-center mt-3">
                <a href="cart" class="btn btn-link text-muted font-weight-bold"><i class="fas fa-chevron-left mr-1"></i> Back to Cart</a>
            </div>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>

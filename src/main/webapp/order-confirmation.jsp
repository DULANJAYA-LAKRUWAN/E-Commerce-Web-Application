<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Confirmation - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
    <style>
        .confirmation-card { border-radius: 20px; border: none; padding: 3rem; background-color: #f0fdf4; box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1); }
        .checkmark-icon { font-size: 5rem; color: #22c55e; }
        .order-id-badge { font-size: 1.25rem; font-weight: 700; color: #166534; padding: 0.5rem 1.5rem; background-color: rgba(34, 197, 94, 0.1); border-radius: 50px; }
        .btn-return { background-color: #4f46e5; border: none; font-weight: 700; border-radius: 12px; padding: 0.75rem 2rem; transition: transform 0.2s; }
        .btn-return:hover { transform: translateY(-3px); background-color: #4338ca; }
    </style>
</head>
<body>

<jsp:include page="navbar.jsp"/>

<div class="container mb-5">
    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card confirmation-card text-center p-5 shadow-sm">
                <i class="fas fa-check-circle checkmark-icon mb-4"></i>
                <h1 class="display-5 font-weight-bold text-success mb-3">Order Placed Successfully!</h1>
                <p class="h5 text-muted mb-4 font-italic">Thank you, ${user.name}! Your order has been received and is being processed.</p>
                <div class="mb-5 d-flex flex-column align-items-center">
                    <span class="text-uppercase text-muted font-weight-bold mb-2">Order Tracking ID</span>
                    <span class="order-id-badge">#ES-ORD-${order.id * 1234}</span>
                </div>
                <div class="alert bg-white border-0 shadow-sm p-4 text-left mb-5 rounded-lg">
                    <h6 class="font-weight-bold text-muted text-uppercase mb-3"><i class="fas fa-info-circle mr-1"></i> Order Details:</h6>
                    <div class="d-flex justify-content-between mb-2">
                        <span>Items Ordered</span>
                        <span class="font-weight-bold">${order.items.size()} Items</span>
                    </div>
                    <div class="d-flex justify-content-between">
                        <span>Total Paid</span>
                        <div class="h5 mb-4">Total Amount Paid: <span class="text-primary">Rs. <fmt:formatNumber value="${order.totalAmount}" minFractionDigits="2"/></span></div>
                    </div>
                </div>
                <a href="products" class="btn btn-primary btn-return px-5 shadow text-white font-weight-bold">
                    <i class="fas fa-home mr-2"></i> RETURN HOME
                </a>
                <p class="mt-4 small text-muted">A confirmation email has been sent to <strong>${user.email}</strong></p>
            </div>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>

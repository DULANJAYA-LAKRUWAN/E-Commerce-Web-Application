<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order History - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body class="bg-light">
    <jsp:include page="navbar.jsp" />

    <div class="container my-5">
        <h2 class="mb-4">Your Order History</h2>

        <c:if test="${empty orders}">
            <div class="alert alert-info">You haven't placed any orders yet.</div>
        </c:if>

        <c:forEach var="order" items="${orders}">
            <div class="card mb-3 shadow-sm">
                <div class="card-header bg-white d-flex justify-content-between align-items-center">
                    <div>
                        <span class="text-muted small">ORDER PLACED</span><br>
                        <strong><fmt:formatDate value="${order.orderDate}" pattern="MMM dd, yyyy" /></strong>
                    </div>
                    <div>
                        <span class="text-muted small">TOTAL</span><br>
                        <strong>Rs. <fmt:formatNumber value="${order.totalAmount}" minFractionDigits="2"/></strong>
                    </div>
                    <div>
                        <span class="text-muted small">ORDER #</span><br>
                        <strong>${order.id}</strong>
                    </div>
                </div>
                <div class="card-body">
                    <ul class="list-group list-group-flush">
                        <c:forEach var="item" items="${order.items}">
                            <li class="list-group-item d-flex align-items-center">
                                <img src="${item.product.image}" alt="${item.product.name}" style="width: 60px; height: 60px; object-fit: cover;" class="mr-3 rounded">
                                <div class="flex-grow-1">
                                    <h6 class="mb-0">${item.product.name}</h6>
                                    <small class="text-muted">Quantity: ${item.quantity}</small>
                                </div>
                                <div class="text-right">
                                    <span class="font-weight-bold">Rs. <fmt:formatNumber value="${item.price}" minFractionDigits="2"/></span>
                                </div>
                            </li>
                        </c:forEach>
                    </ul>
                </div>
            </div>
        </c:forEach>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        .card-stat { border-radius: 15px; border: none; box-shadow: 0 4px 6px rgba(0,0,0,0.1); transition: transform 0.2s; }
        .card-stat:hover { transform: translateY(-5px); }
    </style>
</head>
<body class="bg-light text-dark">
    <jsp:include page="navbar.jsp" />

    <div class="container my-5">
        <h2 class="mb-4">Dashboard Overview</h2>
        
        <div class="row mb-5">
            <div class="col-md-4">
                <div class="card card-stat bg-white p-4">
                    <h6 class="text-muted text-uppercase mb-2 small font-weight-bold">Total Revenue</h6>
                    <h3 class="text-primary mb-0 font-weight-bold">Rs. <fmt:formatNumber value="${totalRevenue}" minFractionDigits="2"/></h3>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card card-stat bg-white p-4">
                    <h6 class="text-muted text-uppercase mb-2 small font-weight-bold">Total Orders</h6>
                    <h3 class="text-success mb-0 font-weight-bold">${orderCount}</h3>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card card-stat bg-white p-4">
                    <h6 class="text-muted text-uppercase mb-2 small font-weight-bold">Products Managed</h6>
                    <h3 class="text-info mb-0 font-weight-bold">${productCount}</h3>
                </div>
            </div>
        </div>

        <div class="card shadow-sm border-0 rounded-lg">
            <div class="card-header bg-white font-weight-bold">Recent Customer Orders</div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead class="thead-light">
                            <tr>
                                <th>ORDER ID</th>
                                <th>CUSTOMER</th>
                                <th>DATE</th>
                                <th>AMOUNT</th>
                                <th>STATUS</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${recentOrders}">
                                <tr>
                                    <td>#${order.id}</td>
                                    <td>${order.user.name} <br> <small class="text-muted">${order.user.email}</small></td>
                                    <td><fmt:formatDate value="${order.orderDate}" pattern="MMM dd, yyyy HH:mm" /></td>
                                    <td class="font-weight-bold">Rs. <fmt:formatNumber value="${order.totalAmount}" minFractionDigits="2"/></td>
                                    <td><span class="badge badge-success px-3 py-2 rounded-pill">COMPLETED</span></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Products - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body class="bg-light">
    <jsp:include page="navbar.jsp" />

    <div class="container my-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="mb-0">Product Management</h2>
            <a href="products?action=new" class="btn btn-primary btn-sm px-4 rounded-pill shadow-sm">Add New Product</a>
        </div>

        <div class="card shadow-sm border-0 mb-5">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead class="thead-light">
                            <tr>
                                <th>IMAGE</th>
                                <th>NAME</th>
                                <th>CATEGORY</th>
                                <th>PRICE</th>
                                <th class="text-right">ACTIONS</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="product" items="${products}">
                                <tr>
                                    <td><img src="${product.image}" alt="${product.name}" style="width: 50px; height: 50px; object-fit: cover;" class="rounded border"></td>
                                    <td>
                                        <div class="font-weight-bold">${product.name}</div>
                                        <small class="text-muted text-truncate d-inline-block" style="max-width: 200px;">${product.description}</small>
                                    </td>
                                    <td><span class="badge badge-info text-white font-weight-normal px-2 py-1">${product.category.name}</span></td>
                                    <td class="font-weight-bold">Rs. <fmt:formatNumber value="${product.price}" minFractionDigits="2"/></td>
                                    <td class="text-right">
                                        <a href="products?action=edit&id=${product.id}" class="btn btn-outline-info btn-sm rounded-pill"><i class="fas fa-edit"></i> Edit</a>
                                        <a href="products?action=delete&id=${product.id}" class="btn btn-outline-danger btn-sm rounded-pill ml-2" onclick="return confirm('Are you sure you want to delete this product?')"><i class="fas fa-trash-alt"></i> Delete</a>
                                    </td>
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

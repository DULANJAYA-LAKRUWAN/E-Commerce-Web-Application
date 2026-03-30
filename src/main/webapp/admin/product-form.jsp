<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>${product != null ? 'Edit' : 'Add'} Product - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        .card-form { border-radius: 20px; border: none; box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1); }
    </style>
</head>
<body class="bg-light">
    <jsp:include page="navbar.jsp" />

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card card-form p-5 bg-white">
                    <h3 class="font-weight-bold mb-4">${product != null ? 'Edit Existing' : 'Register New'} Product</h3>

                    <form action="products?action=save" method="POST">
                        <c:if test="${product != null}">
                            <input type="hidden" name="id" value="${product.id}">
                        </c:if>

                        <div class="form-group mb-4">
                            <label class="text-muted small font-weight-bold">Product Name</label>
                            <input type="text" name="name" class="form-control rounded-pill px-4" value="${product.name}" required>
                        </div>

                        <div class="form-group mb-4">
                            <label class="text-muted small font-weight-bold">Description</label>
                            <textarea name="description" class="form-control rounded-lg px-4 py-3" rows="3" required>${product.description}</textarea>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group mb-4">
                                    <label class="text-muted small font-weight-bold">Price (Rs.)</label>
                                    <input type="number" step="0.01" name="price" class="form-control rounded-pill px-4" value="${product.price}" required>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group mb-4">
                                    <label class="text-muted small font-weight-bold">Category</label>
                                    <select name="categoryId" class="form-control rounded-pill px-4" required>
                                        <c:forEach var="cat" items="${categories}">
                                            <option value="${cat.id}" ${product.category.id == cat.id ? 'selected' : ''}>${cat.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="form-group mb-5">
                            <label class="text-muted small font-weight-bold">Image URL</label>
                            <input type="text" name="image" class="form-control rounded-pill px-4" value="${product.image}" required>
                            <small class="text-muted ml-3">Example: https://example.com/image.jpg</small>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="products" class="btn btn-outline-secondary btn-sm px-5 py-2 font-weight-bold rounded-pill">Cancel</a>
                            <button type="submit" class="btn btn-primary px-5 py-2 font-weight-bold shadow-sm rounded-pill">Save Product</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

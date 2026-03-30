<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">
    <style>
        body { background-color: #f4f7f6; }
        .login-card { border-radius: 12px; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1), 0 2px 4px -1px rgba(0,0,0,0.06); border: none; }
        .btn-primary { background-color: #4f46e5; border: none; transition: background-color 0.2s; }
        .btn-primary:hover { background-color: #4338ca; }
    </style>
</head>
<body>

<jsp:include page="navbar.jsp"/>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card login-card p-4">
                <h3 class="text-center mb-4">Login to Your Account</h3>
                <c:choose>
                    <c:when test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:when>
                    <c:when test="${not empty param.error}">
                        <div class="alert alert-danger">${param.error}</div>
                    </c:when>
                </c:choose>
                <c:choose>
                    <c:when test="${not empty success}">
                        <div class="alert alert-success">${success}</div>
                    </c:when>
                    <c:when test="${not empty param.success}">
                        <div class="alert alert-success">${param.success}</div>
                    </c:when>
                </c:choose>
                <form action="login" method="POST">
                    <div class="form-group">
                        <label>Email address</label>
                        <input type="email" name="email" class="form-control" placeholder="Enter email" value="${email}" required>
                    </div>
                    <div class="form-group">
                        <label>Password</label>
                        <div class="input-group">
                            <input type="password" name="password" class="form-control" placeholder="Password" id="password" required>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary btn-block py-2">Login</button>
                    <p class="text-center mt-3 small text-muted">Don't have an account? <a href="register" class="text-primary font-weight-bold">Register here</a></p>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>

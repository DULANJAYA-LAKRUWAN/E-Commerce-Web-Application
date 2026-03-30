<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error - E-SHOP</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body { background-color: #f8fafc; display: flex; align-items: center; justify-content: center; height: 100vh; }
        .error-card { border-radius: 20px; padding: 3rem; box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1); background: white; text-align: center; }
        .error-code { font-size: 5rem; font-weight: 800; color: #ef4444; }
    </style>
</head>
<body>
    <div class="error-card">
        <div class="error-code">Oops!</div>
        <h3 class="mb-4">Something went wrong.</h3>
        <p class="text-muted mb-4">We encountered an unexpected error. Please try again or return to the home page.</p>
        <a href="products" class="btn btn-primary px-5 py-2 font-weight-bold shadow rounded-pill">Back to Home</a>
    </div>
</body>
</html>

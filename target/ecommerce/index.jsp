<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="includes/header.jsp" %>

<div class="container text-center py-5">
    <h1 class="display-4 fw-bold">Welcome to EShop</h1>
    <p class="lead text-muted mb-5">Your one-stop shop for everything you need. Quality products at unbeatable prices.</p>
    
    <a href="products" class="btn btn-primary btn-lg px-5 py-3 rounded-pill shadow-sm">
        <i class="fas fa-shopping-bag me-2"></i> Start Shopping Now
    </a>
</div>

<div class="row mt-5 text-center">
    <div class="col-md-4 mb-4">
        <div class="card h-100 border-0 shadow-sm p-4">
            <i class="fas fa-truck fa-3x text-primary mb-3"></i>
            <h4>Fast Delivery</h4>
            <p class="text-muted">We deliver your products globally within a few business days.</p>
        </div>
    </div>
    <div class="col-md-4 mb-4">
        <div class="card h-100 border-0 shadow-sm p-4">
            <i class="fas fa-lock fa-3x text-success mb-3"></i>
            <h4>Secure Payments</h4>
            <p class="text-muted">All our payments are heavily encrypted and 100% secure.</p>
        </div>
    </div>
    <div class="col-md-4 mb-4">
        <div class="card h-100 border-0 shadow-sm p-4">
            <i class="fas fa-undo fa-3x text-danger mb-3"></i>
            <h4>Easy Returns</h4>
            <p class="text-muted">Return any product easily within 30 days of purchase.</p>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>VegMart | Login</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <!-- Common Custom CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/vegmart.css">
</head>

<body>

<jsp:include page="header.jsp" />

<div class="page-bg">
    <div class="login-card">

        <h2 class="title">Welcome Back</h2>
        <p class="subtitle">Login to continue shopping</p>

        <!-- Error -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger text-center">
                ${error}
            </div>
        </c:if>

        <!-- Success -->
        <c:if test="${not empty msg}">
            <div class="alert alert-success text-center">
                ${msg}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/user/login" method="post">

            <div class="mb-3">
                <label class="form-label">Email ID</label>
                <input type="email" name="email"
                       class="form-control"
                       placeholder="Enter your email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password"
                       class="form-control"
                       placeholder="Enter your password" required>
            </div>

            <button type="submit" class="btn btn-success w-100">
                Login
            </button>

            <div class="text-center mt-3">
                New to VegMart?
                <a href="${pageContext.request.contextPath}/user/register"
                   class="text-success fw-bold">
                    Create Account
                </a>
            </div>

        </form>
    </div>
</div>

<jsp:include page="footer.jsp"/>

<script src="${pageContext.request.contextPath}/resources/js/bootstrap.bundle.min.js"></script>
</body>
</html>

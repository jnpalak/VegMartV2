<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - VegMart</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <!-- Custom CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/vegmart.css">
</head>

<body>

<!-- Header -->
<jsp:include page="header.jsp" />

<div class="min-vh-100 d-flex align-items-start"
     style="background:#eaffea; padding-top:20px;">

    <div class="container">
        <div class="register-card">

            <h2 class="text-center mb-3 title">
                Create Your VegMart Account
            </h2>

            <!-- Success message -->
            <c:if test="${not empty msg}">
                <div class="alert alert-success text-center">
                    <strong>${msg}</strong>
                </div>
            </c:if>

            <!-- General error -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger text-center">
                    ${error}
                </div>
            </c:if>

            <!-- Email exists error -->
            <c:if test="${not empty emailerror}">
                <div class="alert alert-danger text-center">
                    <strong>${emailerror}</strong>
                </div>
            </c:if>

            <!-- Registration Form -->
            <form action="${pageContext.request.contextPath}/user/register"
                  method="post">

                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <input type="text"
                           name="name"
                           class="form-control"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email ID</label>
                    <input type="email"
                           name="email"
                           class="form-control"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Mobile Number</label>
                    <input type="text"
                           name="mobile"
                           class="form-control"
                           pattern="[0-9]{10}"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Full Address</label>
                    <textarea name="address"
                              class="form-control"
                              rows="2"
                              required></textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password"
                           name="password"
                           class="form-control"
                           minlength="6"
                           required>
                </div>

                <button type="submit"
                        class="btn btn-success w-100">
                    Register
                </button>

                <div class="text-center mt-3">
                    Already have an account?
                    <a href="${pageContext.request.contextPath}/user/login"
                       class="text-success fw-bold">
                        Login
                    </a>
                </div>

            </form>

        </div>
    </div>
</div>

<!-- Footer -->
<jsp:include page="footer.jsp" />

<!-- Bootstrap JS (optional) -->
<script src="${pageContext.request.contextPath}/resources/js/bootstrap.bundle.min.js"></script>

</body>
</html>

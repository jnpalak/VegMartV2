<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Change Password | VegMart</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>

<body class="d-flex flex-column min-vh-100"
      style="background:#eaffea !important;">

<!-- ================= LOGIN CHECK ================= -->
<c:if test="${empty sessionScope.userObj}">
    <c:redirect url="/user/login"/>
</c:if>

<!-- HEADER -->
<jsp:include page="header.jsp"/>

<!-- ================= MAIN CONTENT ================= -->
<main class="flex-fill">
    <div class="container mt-5" style="max-width:450px;">
        <div class="card shadow-lg p-4 rounded-4">

            <h4 class="text-success fw-bold text-center mb-4">
                Change Password
            </h4>

            <!-- SUCCESS / ERROR MESSAGE -->
            <c:if test="${not empty msg}">
                <div class="alert alert-danger text-center">
                    ${msg}
                </div>
            </c:if>

            <c:if test="${not empty success}">
                <div class="alert alert-success text-center">
                    ${success}
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/change-password"
                  method="post">

                <div class="mb-3">
                    <label class="form-label fw-semibold">
                        Old Password
                    </label>
                    <input type="password"
                           class="form-control"
                           name="oldPassword"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold">
                        New Password
                    </label>
                    <input type="password"
                           class="form-control"
                           name="newPassword"
                           required>
                </div>

                <button class="btn btn-success w-100 fw-bold">
                    Update Password
                </button>

                <div class="text-center mt-3">
                    <a href="javascript:history.back()"
                       class="btn btn-outline-success px-3">
                        Back
                    </a>
                </div>
            </form>

        </div>
    </div>
</main>

<!-- FOOTER -->
<jsp:include page="footer.jsp"/>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Admin | VegMart</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <!-- Common CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/vegmart.css">

    <style>
        body {
            background: #eaffea !important;
            font-family: Segoe UI, sans-serif;
        }
        .card-box {
            background: #ffffff;
            padding: 25px 30px;
            border-radius: 12px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.12);
        }
        .section-title {
            font-size: 20px;
            font-weight: 700;
            color: #2e7d32;
            margin-bottom: 15px;
            text-align: center;
        }
    </style>
</head>

<body>

<!-- HEADER -->
<jsp:include page="header.jsp" />

<!-- ACCESS CHECK -->
<c:if test="${sessionScope.userObj == null || sessionScope.userObj.userType ne 'admin'}">
    <c:redirect url="/user/login"/>
</c:if>

<div class="container my-4">
    <div class="row g-4">

        <!-- LEFT: ADD ADMIN FORM -->
        <div class="col-md-4">
            <div class="card-box">

                <h5 class="section-title">Add Admin</h5>

                <!-- messages -->
                <c:if test="${not empty success}">
                    <div class="alert alert-success text-center">${success}</div>
                </c:if>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger text-center">${error}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/admin/add"
                      method="post">

                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <input type="text" name="name"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Mobile Number</label>
                        <input type="text" name="mobile"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" name="email"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input type="password" name="password"
                               class="form-control" required>
                    </div>

                    <button class="btn btn-success w-100">
                        Register
                    </button>
                </form>
            </div>
        </div>

        <!-- RIGHT: ADMIN LIST -->
        <div class="col-md-8">
            <div class="card-box">

                <h5 class="section-title">Admin Details</h5>

                <table class="table table-bordered text-center align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>Full Name</th>
                        <th>Contact No.</th>
                        <th>Email</th>
                        <th>Action</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:forEach var="u" items="${adminList}">
                        <c:if test="${u.userType eq 'admin'}">
                            <tr>
                                <td>${u.name}</td>
                                <td>${u.mobile}</td>
                                <td>${u.email}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/admin/delete"
                                          method="post"
                                          onsubmit="return confirm('Delete this admin?');">
                                        <input type="hidden"
                                               name="adminId"
                                               value="${u.userId}">
                                        <button class="btn btn-danger btn-sm">
                                            Delete
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        </c:if>
                    </c:forEach>
                    </tbody>
                </table>

                <div class="text-center mt-4">
                    <a href="javascript:history.back()"
                       class="btn btn-outline-success px-4">
                        Back
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- FOOTER -->
<jsp:include page="footer.jsp" />

<!-- Bootstrap JS -->
<script src="${pageContext.request.contextPath}/resources/js/bootstrap.bundle.min.js"></script>

</body>
</html>

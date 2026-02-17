<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Manage Users | Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background: #eaffea !important;
            font-family: Segoe UI, sans-serif;
        }

        .table-box {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-top: 40px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }

        .table thead {
            background: #2e7d32;
            color: white;
            font-size: 15px;
        }

        .btn-delete {
            background: #d32f2f;
            border: none;
            padding: 5px 15px;
            color: white;
            font-weight: 600;
            border-radius: 6px;
        }

        .btn-delete:hover {
            background: #b71c1c;
        }
    </style>
</head>

<body>

<!-- ================= ACCESS CHECK ================= -->
<c:if test="${empty sessionScope.userObj || sessionScope.userObj.userType ne 'admin'}">
    <c:redirect url="/user/login"/>
</c:if>

<!-- HEADER -->
<jsp:include page="header.jsp"/>

<div style="background:#eaffea; min-height:100vh; padding-top:10px;">
<div class="container">

    <div class="table-box">

        <h3 class="fw-bold mb-4 text-success text-center">User Details</h3>

        <!-- ================= FLASH MESSAGE ================= -->
        <c:if test="${not empty message}">
            <div class="alert alert-${messageType} alert-dismissible fade show" role="alert">
                ${message}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <table class="table table-bordered text-center align-middle">
            <thead>
            <tr>
                <th>Full Name</th>
                <th>Email</th>
                <th>Mobile No</th>
                <th>Address</th>
                <th>Action</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="u" items="${users}">
                <tr>
                    <td>${u.name}</td>
                    <td>${u.email}</td>
                    <td>${u.mobile}</td>
                    <td>${u.address}</td>

                    <td>
                        <c:choose>
                            <c:when test="${u.userType eq 'normal'}">
                                <form action="${pageContext.request.contextPath}/admin/deleteuser"
                                      method="post"
                                      onsubmit="return confirm('Delete this user?');">
                                    <input type="hidden" name="uid" value="${u.userId}">
                                    <button class="btn-delete">Delete</button>
                                </form>
                            </c:when>

                            <c:otherwise>
                                <span class="badge bg-success">Admin / Protected</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <div class="d-flex justify-content-center mt-3">
            <a href="javascript:history.back()"
               class="btn btn-outline-success"
               style="width:30%;">Back</a>
        </div>

    </div>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

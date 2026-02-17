<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Products | Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background: #eaffea !important;
            font-family: 'Segoe UI', sans-serif;
        }

        .table-box {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-top: 30px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.1);
        }

        .table thead {
            background: #2e7d32;
            color: white;
        }

        .prod-img {
            height: 55px;
            width: 55px;
            object-fit: cover;
            border-radius: 6px;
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
        <h3 class="fw-bold mb-4 text-success text-center">View Products</h3>

        <table class="table table-bordered align-middle text-center">
            <thead>
                <tr>
                    <th>Image</th>
                    <th>Title</th>
                    <th>Stock</th>
                    <th>Category</th>
                    <th>Original Price</th>
                    <th>Discount</th>
                    <th>Discount Price</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
            <c:forEach var="v" items="${vegList}">
                <tr>

                    <td>
                        <img src="${pageContext.request.contextPath}/img/Products/${v.pImage}"
                             class="prod-img">
                    </td>

                    <td>${v.name}</td>

                    <td>${v.quantityInStock}</td>

                    <td>${v.category.categoryName}</td>

                    <td>₹ ${v.price}</td>

                    <td>${v.discount} %</td>

                    <td>₹ ${v.priceAfterDis}</td>

                    <td>
                        <a href="${pageContext.request.contextPath}/edit-product?pid=${v.vegetableId}"
                           class="btn btn-primary btn-sm fw-bold me-2">
                            Edit
                        </a>

                        <a href="${pageContext.request.contextPath}/product/delete?pid=${v.vegetableId}"
                           class="btn btn-danger btn-sm fw-bold me-2"
                           onclick="return confirm('Are you sure to delete this product?');">
                            Delete
                        </a>

                        <a href="${pageContext.request.contextPath}/apply-discount?pid=${v.vegetableId}"
                           class="btn btn-warning btn-sm fw-bold">
                            Discount
                        </a>
                    </td>

                </tr>
            </c:forEach>

            <c:if test="${empty vegList}">
                <tr>
                    <td colspan="8" class="text-center text-muted">
                        No products found
                    </td>
                </tr>
            </c:if>

            </tbody>
        </table>

        <div class="d-flex justify-content-center mt-3">
            <a href="javascript:history.back()"
               class="btn btn-outline-success"
               style="width:50%;">
                Back
            </a>
        </div>
    </div>

</div>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Discount</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #eaffea !important;
            font-family: 'Segoe UI', sans-serif;
        }

        .box {
            max-width: 500px;
            min-height: 400px;
            background: #ffffff;
            margin: 60px auto;
            padding: 25px 30px;
            border-radius: 12px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.15);
        }

        .box h3 {
            text-align: center;
            font-weight: 700;
            margin-bottom: 10px;
            color: #2e7d32;
        }

        .err {
            color: red;
            font-size: 15px;
            text-align: center;
            margin-bottom: 10px;
        }

        .form-label {
            font-weight: 600;
            margin-top: 8px;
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

<div class="box">

    <h3>Add Discount</h3>

    <!-- MESSAGE -->
    <c:if test="${not empty sessionScope.msg}">
        <div class="err">${sessionScope.msg}</div>
        <c:remove var="msg" scope="session"/>
    </c:if>

    <form action="${pageContext.request.contextPath}/apply-discount"
          method="post">

        <!-- Product ID -->
        <input type="hidden" name="pid" value="${product.vegetableId}"/>

        <!-- Product Name -->
        <label class="form-label">Product Name</label>
        <input type="text"
               class="form-control"
               value="${product.name}"
               readonly>

        <!-- Price -->
        <label class="form-label">Price</label>
        <input type="text"
               class="form-control"
               value="${product.price}"
               readonly>

        <!-- Discount -->
        <label class="form-label">Discount (%)</label>
        <input type="number"
               class="form-control"
               name="discount"
               min="0"
               max="90"
               required>

        <!-- Buttons -->
        <div class="mt-3 d-flex justify-content-between">
            <button type="submit"
                    class="btn btn-success"
                    style="width:40%; font-weight:600;">
                Add
            </button>

            <a href="javascript:history.back()"
               class="btn btn-outline-success"
               style="width:50%; font-weight:600;">
                Back
            </a>
        </div>
    </form>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>

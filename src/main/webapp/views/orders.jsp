<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Your Orders</title>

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
            padding: 20px;
            border-radius: 14px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }
    </style>
</head>

<body>

<!-- ================= LOGIN CHECK ================= -->
<c:if test="${empty sessionScope.userObj}">
    <c:redirect url="/user/login"/>
</c:if>

<jsp:include page="header.jsp"/>

<div class="container mt-4">

    <h2 class="text-center fw-bold mb-4">Your Orders</h2>

    <div class="table-box">

        <table class="table table-bordered text-center align-middle">
            <thead class="table-success">
            <tr>
                <th>Order Date</th>
                <th>Order ID</th>
                <th>Product</th>
                <th>Quantity</th>
                <th>Total Price</th>
                <th>Payment Type</th>
                <th>Status</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="o" items="${orders}">
                <c:forEach var="oi" items="${o.items}">
                    <tr>
                        <td>${o.orderDate}</td>

                        <td class="fw-bold text-success">
                            PROD-ORD-00${o.orderId}
                        </td>

                        <td>${oi.vegetable.name}</td>

                        <td>${oi.quantity}</td>

                        <td>
                            ₹ ${oi.vegetable.price * oi.quantity}
                        </td>

                        <td>${o.paymentMode}</td>

                        <td>${o.status}</td>
                    </tr>
                </c:forEach>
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

<jsp:include page="footer.jsp"/>

</body>
</html>

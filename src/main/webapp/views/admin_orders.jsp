<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <title>Customer Orders</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background: #eaffea !important;
            font-family: Segoe UI;
        }

        .table-box {
            background: white;
            padding: 20px;
            border-radius: 14px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }

        .status-processing { color:#ff9800; font-weight:600; }
        .status-received   { color:#0288d1; font-weight:600; }
        .status-packed     { color:#7b1fa2; font-weight:600; }
        .status-delivery   { color:#e65100; font-weight:600; }
        .status-delivered  { color:#2e7d32; font-weight:600; }
    </style>
</head>

<body>

<!-- ================= ACCESS CHECK ================= -->
<c:if test="${empty sessionScope.userObj || sessionScope.userObj.userType ne 'admin'}">
    <c:set var="msg" value="Access denied!" scope="session"/>
    <c:redirect url="/user/login"/>
</c:if>

<jsp:include page="header.jsp"/>

<div class="container mt-4">

    <h2 class="text-center fw-bold mb-4">Customer Orders</h2>

    <div class="table-box">

        <table class="table table-bordered text-center align-middle">
            <thead class="table-success">
            <tr>
                <th>Order Date</th>
                <th>Order ID</th>
                <th>Delivery Address</th>
                <th>Product Details</th>
                <th>Payment Type</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="o" items="${orders}">
                <tr>

                    <td>${o.orderDate}</td>

                    <td class="fw-bold text-success">
                        PROD-ORD-00${o.orderId}
                    </td>

                    <td>
                        <b>${o.user.name}</b><br>
                        ${o.user.address}<br>
                        Mob: ${o.user.mobile}
                    </td>

                    <td style="text-align:left; line-height:22px;">
                        <c:forEach var="oi" items="${o.items}">
                            <div style="margin-bottom:4px;">
                                <b>${oi.vegetable.name}</b>
                                &nbsp; | &nbsp;
                                Qty: ${oi.quantity}
                                &nbsp; | &nbsp;
                                ₹ ${oi.vegetable.price * oi.quantity}
                            </div>
                        </c:forEach>
                    </td>

                    <td>${o.paymentMode}</td>

                    <!-- ================= STATUS ================= -->
                    <td>
                        <c:set var="statusClass" value="status-processing"/>

                        <c:if test="${fn:contains(o.status, 'Received')}">
                            <c:set var="statusClass" value="status-received"/>
                        </c:if>
                        <c:if test="${fn:contains(o.status, 'Packed')}">
                            <c:set var="statusClass" value="status-packed"/>
                        </c:if>
                        <c:if test="${fn:contains(o.status, 'Out')}">
                            <c:set var="statusClass" value="status-delivery"/>
                        </c:if>
                        <c:if test="${fn:contains(o.status, 'Delivered')}">
                            <c:set var="statusClass" value="status-delivered"/>
                        </c:if>

                        <span class="${statusClass}">
                            ${o.status}
                        </span>
                    </td>

                    <!-- ================= ACTION ================= -->
                    <td>
                        <form action="${pageContext.request.contextPath}/updateOrderStatus" method="post">
                            <input type="hidden" name="orderId" value="${o.orderId}">
                            <select name="status" class="form-select mb-2">
                                <option>Order Processing</option>
                                <option>Order Received</option>
                                <option>Order Packed</option>
                                <option>Out for Delivery</option>
                                <option>Order Delivered</option>
                            </select>
                            <button class="btn btn-primary btn-sm w-100">
                                Update
                            </button>
                        </form>
                    </td>

                </tr>
            </c:forEach>
            </tbody>
        </table>

        <div class="text-center mt-4">
            <a href="javascript:history.back()" class="btn btn-outline-success px-4">
                Back
            </a>

            <a href="${pageContext.request.contextPath}/admin/orders/excel" class="btn btn-success ms-2">
                Download Orders (Excel)
            </a>
        </div>

    </div>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>

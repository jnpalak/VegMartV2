<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout | VegMart</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #eaffea !important;
            font-family: "Segoe UI", sans-serif;
        }

        .address-box, .summary-box {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        }

        .summary-label {
            font-weight: 600;
            color: #2e7d32;
        }

        .place-btn {
            background: #2e7d32;
            color: white;
            font-weight: 600;
            width: 100%;
            font-size: 18px;
            padding: 10px;
        }

        .header-green {
            background-color: #2e7d32;
            color: white;
        }
    </style>
</head>

<body>

<!-- ================= ACCESS CHECK ================= -->
<c:if test="${empty sessionScope.userObj}">
    <c:set var="msg" value="Please login first!" scope="session"/>
    <c:redirect url="/user/login"/>
</c:if>

<jsp:include page="header.jsp"/>

<!-- ================= CALCULATIONS ================= -->
<c:set var="amount" value="0"/>

<c:forEach var="ci" items="${sessionScope.cart.values()}">
    <c:set var="amount" value="${amount + ci.totalPrice}"/>
</c:forEach>

<c:set var="shipping" value="${amount > 500 ? 0 : 50}"/>
<c:set var="tax" value="${amount * 0.05}"/>
<c:set var="grandTotal" value="${amount + shipping + tax}"/>

<div class="container my-5">

    <h2 class="text-center fw-bold mb-4">Checkout Page</h2>

    <div class="row">

        <!-- ================= LEFT: CART ================= -->
        <div class="col-md-7">

            <table class="table table-bordered text-center align-middle">
                <thead class="header-green">
                <tr>
                    <th>Image</th>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Total Price</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="ci" items="${sessionScope.cart.values()}">
                    <tr>
                        <td>
                            <img src="${pageContext.request.contextPath}/img/Products/${ci.image}"
                                 width="60">
                        </td>
                        <td>${ci.name}</td>
                        <td>₹ ${ci.price}</td>
                        <td>${ci.quantity} kg</td>
                        <td>₹ ${ci.totalPrice}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>

            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/index"
                   class="btn btn-success px-4">Continue</a>
                <a href="javascript:history.back()"
                   class="btn btn-outline-success px-4">Back</a>
            </div>
        </div>

        <!-- ================= RIGHT: SUMMARY ================= -->
        <div class="col-md-5">

            <!-- ADDRESS -->
            <div class="address-box mb-3">
                <h5 class="summary-label mb-3">Delivery Address</h5>

                <p><b>${sessionScope.userObj.name}</b></p>
                <p>${sessionScope.userObj.address}</p>
                <p>Mobile No: ${sessionScope.userObj.mobile}</p>

                <a href="${pageContext.request.contextPath}/profile"
                   class="text-primary fw-bold">Change Address</a>
            </div>

            <!-- PAYMENT -->
            <div class="summary-box mb-3">

                <h5 class="summary-label mb-3">Payment</h5>

                <p>
                    Amount:
                    <span class="float-end">₹ ${amount}</span>
                </p>

                <p>
                    Shipping Charge:
                    <span class="float-end">
                        <c:choose>
                            <c:when test="${shipping == 0}">
                                FREE
                            </c:when>
                            <c:otherwise>
                                ₹ ${shipping}
                            </c:otherwise>
                        </c:choose>
                    </span>
                </p>

                <p>
                    Tax (5%):
                    <span class="float-end">
                        ₹ <fmt:formatNumber value="${tax}" type="number" maxFractionDigits="2"/>
                    </span>
                </p>

                <hr>

                <h5>
                    Total Amount:
                    <span class="float-end fw-bold">
                        ₹ <fmt:formatNumber value="${grandTotal}" type="number" maxFractionDigits="2"/>
                    </span>
                </h5>

                <form action="${pageContext.request.contextPath}/order/place"
                      method="post" class="mt-4">

                    <label class="form-label fw-bold">Payment Mode</label>
                    <select class="form-control mb-3"
                            name="paymentMode" required>
                        <option value="">-- Select --</option>
                        <option value="COD">Cash On Delivery</option>
                        <option value="ONLINE">Online Payment</option>
                    </select>

                    <button class="place-btn">Place Order</button>
                </form>
            </div>
        </div>

    </div>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>

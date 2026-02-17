<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>Pay Online | VegMart</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

    <style>
        body {
            background:#eaffea !important;
            font-family: Segoe UI, sans-serif;
        }
        .pay-box {
            width:400px;
            margin:120px auto;
            background:white;
            padding:25px;
            border-radius:15px;
            text-align:center;
            box-shadow:0 8px 20px rgba(0,0,0,0.15);
        }
        .btn-pay {
            background:#2e7d32;
            color:white;
            padding:12px 20px;
            border:none;
            width:100%;
            font-size:18px;
            font-weight:600;
        }
    </style>
</head>

<body>

<!-- ================= SESSION CHECK ================= -->
<c:if test="${empty sessionScope.userObj || empty sessionScope.razorpayAmount}">
    <c:redirect url="/"/>
</c:if>

<!-- HEADER -->
<jsp:include page="header.jsp"/>

<div class="pay-box">
    <h3 class="fw-bold">Complete Payment</h3>
    <p class="text-muted">Secure payment powered by Razorpay</p>

    <button class="btn-pay" onclick="payNow()">
        Pay Now
    </button>
</div>

<script>
function payNow() {

    var options = {
        "key": "rzp_test_RwynRhSsnQlugi",
        "amount": "${sessionScope.razorpayAmount}",
        "currency": "INR",
        "name": "VegMart",
        "description": "Vegetable Purchase",

        "handler": function (response) {

            var form = document.createElement("form");
            form.method = "POST";
            form.action = "${pageContext.request.contextPath}/payment/success";

            var input = document.createElement("input");
            input.type = "hidden";
            input.name = "razorpay_payment_id";
            input.value = response.razorpay_payment_id;

            form.appendChild(input);
            document.body.appendChild(form);
            form.submit();
        },

        "prefill": {
            "name": "${sessionScope.userObj.name}",
            "email": "${sessionScope.userObj.email}",
            "contact": "${sessionScope.userObj.mobile}"
        },

        "theme": {
            "color": "#2e7d32"
        }
    };

    var rzp = new Razorpay(options);
    rzp.open();
}
</script>

<!-- FOOTER -->
<jsp:include page="footer.jsp"/>

</body>
</html>

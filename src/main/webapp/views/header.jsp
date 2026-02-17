<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!-- BOOTSTRAP CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- BOOTSTRAP ICONS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<nav class="navbar navbar-expand-lg bg-white shadow-sm sticky-top p-3">
    <div class="container">


        <a class="navbar-brand fw-bold text-success fs-3" href="${pageContext.request.contextPath}/">
                                                                      VegMart
        </a>

        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarContent">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarContent">


            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" style="color:black;" href="${pageContext.request.contextPath}/index">
                                                                                     <i class="bi bi-house-door-fill"></i> Home
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" style="color:black;" href="${pageContext.request.contextPath}/allproducts">
                                                                                                             Vegetables
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" style="color:black;" href="${pageContext.request.contextPath}/about">
                                                                                            About
                    </a>
                </li>
            </ul>


            <form action="${pageContext.request.contextPath}/searchProducts" method="get" class="d-flex me-3">
                <input class="form-control form-control-sm"
                       style="width:300px;"
                       name="keyword"
                       placeholder="Search vegetables...">
            </form>

            <div class="d-flex align-items-center">


                <button class="btn btn-outline-success btn-sm me-3"
                        data-bs-toggle="modal"
                        data-bs-target="#cartModal">

                    <i class="bi bi-cart"></i> Cart

                    <span class="badge bg-success" id="cartCount">
                        <c:choose>
                            <c:when test="${empty sessionScope.cart}">
                                0
                            </c:when>
                            <c:otherwise>
                                ${fn:length(sessionScope.cart)}
                            </c:otherwise>
                        </c:choose>
                    </span>
                </button>

                <c:choose>


                    <c:when test="${empty sessionScope.userObj}">
                        <a href="${pageContext.request.contextPath}/user/login"
                           class="btn btn-outline-success btn-sm me-2 px-3">
                            Login
                        </a>

                        <a href="${pageContext.request.contextPath}/user/register"
                           class="btn btn-outline-success btn-sm me-2 px-3">
                            Sign Up
                        </a>
                    </c:when>


                    <c:when test="${sessionScope.userObj.userType eq 'admin'}">
                        <div class="dropdown">
                            <button class="btn btn-outline-success btn-sm dropdown-toggle px-3"
                                    data-bs-toggle="dropdown">
                                <i class="bi bi-person-circle"></i>
                                ${sessionScope.userObj.name}
                            </button>

                            <ul class="dropdown-menu dropdown-menu-end">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/dashboard">Admin Dashboard</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/profile">My Profile</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/change-password">Settings</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/user/logout">Logout</a></li>
                            </ul>
                        </div>
                    </c:when>


                    <c:otherwise>
                        <div class="dropdown">
                            <button class="btn btn-outline-success btn-sm dropdown-toggle px-3"
                                    data-bs-toggle="dropdown">
                                <i class="bi bi-person-circle"></i>
                                ${sessionScope.userObj.name}
                            </button>

                            <ul class="dropdown-menu dropdown-menu-end">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/profile">My Profile</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/user/orders">My Orders</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/change-password">Settings</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/user/logout">Logout</a></li>
                            </ul>
                        </div>
                    </c:otherwise>

                </c:choose>

            </div>
        </div>
    </div>
</nav>

<!-- CART MODAL -->
<div class="modal fade" id="cartModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">

            <div class="modal-header bg-success text-white">
                <h5 class="modal-title">Your Cart</h5>
                <button type="button" class="btn-close"
                        data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">

                <c:set var="cart1" value="${sessionScope.cart}" />

                <c:choose>

                    <c:when test="${empty cart1}">
                        <p class="text-center text-muted fs-5">
                            Your cart is empty.
                        </p>
                    </c:when>

                    <c:otherwise>

                        <table class="table table-bordered text-center">
                            <thead class="table-success">
                                <tr>
                                    <th>Item Name</th>
                                    <th>Price</th>
                                    <th>Qty</th>
                                    <th>Total</th>
                                    <th>Action</th>
                                    <th>Quantity</th>
                                </tr>
                            </thead>

                            <tbody>
                                <c:forEach var="item" items="${cart1.values()}">

                                    <tr id="row_${item.vegetableId}">

                                        <td>${item.name}</td>

                                        <td>₹ ${item.price}</td>

                                        <td id="qty_${item.vegetableId}">
                                            ${item.quantity} kg
                                        </td>

                                        <td id="total_${item.vegetableId}">
                                            ₹ ${item.totalPrice}
                                        </td>

                                        <td>
                                            <button class="btn btn-danger btn-sm"
                                                    onclick="removeItem(${item.vegetableId})">
                                                Remove
                                            </button>
                                        </td>

                                        <td>
                                            <button class="btn btn-success btn-sm"
                                                    onclick="updateQty(${item.vegetableId}, 'inc')">
                                                +
                                            </button>

                                            <span id="qty_span_${item.vegetableId}">
                                                ${item.quantity}
                                            </span>

                                            <button class="btn btn-warning btn-sm"
                                                    onclick="updateQty(${item.vegetableId}, 'dec')">
                                                -
                                            </button>
                                        </td>

                                    </tr>

                                </c:forEach>
                            </tbody>
                        </table>

                        <h5 class="text-end fw-bold">
                            Total: ₹
                            <span id="grandTotal">
                                ${sessionScope.cartTotal}
                            </span>
                        </h5>

                    </c:otherwise>

                </c:choose>

            </div>

            <!-- FOOTER -->
            <div class="modal-footer d-flex justify-content-center">

                <c:choose>

                    <c:when test="${empty sessionScope.userObj}">
                        <div class="d-flex align-items-center gap-3">
                            <button class="btn btn-secondary"
                                    data-bs-dismiss="modal">
                                Close
                            </button>

                            <button class="btn btn-success" disabled>
                                Checkout
                            </button>

                            <span class="text-danger fw-bold">
                                Please login First
                            </span>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <div class="d-flex align-items-center gap-3">
                            <button class="btn btn-secondary"
                                    data-bs-dismiss="modal">
                                Close
                            </button>

                            <c:if test="${not empty cart1}">
                                <a href="${pageContext.request.contextPath}/checkout"
                                   class="btn btn-success">
                                    Checkout
                                </a>
                            </c:if>
                        </div>
                    </c:otherwise>

                </c:choose>

            </div>

        </div>
    </div>
</div>

<script>
function updateQty(id, actionType) {
    fetch(actionType === 'inc'
        ? '${pageContext.request.contextPath}/cart/increase'
        : '${pageContext.request.contextPath}/cart/decrease', {

        method: 'POST',
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: "vid=" + id
    })

    .then(res => res.text())
    .then(data => {

        let parts = data.split(",");
        let newQty = parts[0];
        let newItemTotal = parts[1];
        let newGrandTotal = parts[2];

        // update item quantity
        document.getElementById("qty_" + id).innerText = newQty;
        document.getElementById("qty_span_" + id).innerText = newQty;
        // update item total
        document.getElementById("total_" + id).innerText = "₹ " + newItemTotal;

        // update grand total
        document.getElementById("grandTotal").innerText = newGrandTotal;
    })

    .catch(err => console.log("Error updating quantity:", err));
}
function removeItem(id) {
    fetch('${pageContext.request.contextPath}/cart/remove', {
        method: 'POST',
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: "vid=" + id
    })
    .then(res => res.text())
    .then(data => {
        let parts = data.split(",");
        let newGrandTotal = parts[0];
        let newCartCount = parts[1];

        // Remove the row from table
        let row = document.getElementById("row_" + id);
        if (row) row.remove();

        // Update grand total
        document.getElementById("grandTotal").innerText = newGrandTotal;

        // Update cart count
        document.getElementById("cartCount").innerText = newCartCount;

        // If cart becomes empty, show empty message
        if (newCartCount == 0) {
            document.querySelector(".modal-body").innerHTML =
                "<p class='text-center text-muted fs-5'>Your cart is empty.</p>";
        }
    })
    .catch(err => console.log("Remove error:", err));
}
</script>



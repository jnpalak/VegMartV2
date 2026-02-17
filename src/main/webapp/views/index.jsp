<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>VegMart – Fresh Vegetables Delivered Fast</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #eaffea !important;
            font-family: 'Segoe UI', sans-serif;
        }

        .hero {
            background: url('https://images.unsplash.com/photo-1542838132-92c53300491e')
                        center/cover no-repeat;
            height: 65vh;
            border-radius: 20px;
            display: flex;
            align-items: center;
            padding: 0 60px;
            color: white;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        .section-title {
            font-weight: bold;
            margin-top: 50px;
            color: #2e7d32;
        }

        .veg-card {
            border-radius: 14px;
            transition: 0.3s;
        }

        .veg-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        .out-container {
            position: relative;
        }

        .out-of-stock-img {
            opacity: 0.35;
            filter: grayscale(100%);
        }

        .out-stock-label {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: rgba(220,53,69,0.9);
            color: white;
            padding: 6px 14px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: bold;
        }
    </style>
</head>

<body>

<!-- HEADER -->
<jsp:include page="header.jsp"/>

<div class="container mt-4">

    <!-- HERO -->
    <div class="hero">
        <div>
            <h1 class="fw-bold display-5">
                Fresh Vegetables Delivered to Your Door
            </h1>
            <p class="lead mt-3">
                Farm-fresh, handpicked & delivered within minutes.
            </p>
            <a href="${pageContext.request.contextPath}/allproducts"
               class="btn btn-light btn-lg px-4">
                Shop Now
            </a>
        </div>
    </div>

    <!-- ================= CATEGORIES ================= -->
    <h2 class="section-title">Shop by Category</h2>

    <div class="row row-cols-3 text-center mt-4">
        <c:forEach var="c" items="${catList}">
            <div class="col mb-4">
                <a href="${pageContext.request.contextPath}/categoryProducts?catId=${c.categoryId}"
                   style="text-decoration:none;color:inherit;">
                    <div class="card p-4 veg-card shadow-sm">
                        <img src="${pageContext.request.contextPath}/img/${c.cImage}"
                             class="rounded mb-3"
                             height="170"
                             style="object-fit:cover;width:100%;">
                        <h5 class="fw-bold">${c.categoryName}</h5>
                    </div>
                </a>
            </div>
        </c:forEach>
    </div>

    <!-- ================= TODAY'S OFFERS ================= -->
    <h2 class="section-title">Today’s Offers</h2>

    <c:set var="count" value="0"/>

    <div class="row mt-3">
        <c:forEach var="v" items="${vegList}">
            <c:if test="${count lt 4}">
                <div class="col-md-3 mb-4">
                    <div class="card p-3 veg-card">

                        <div class="out-container">
                            <img src="${pageContext.request.contextPath}/img/Products/${v.pImage}"
                                 class="product-img ${v.quantityInStock le 0 ? 'out-of-stock-img' : ''}"
                                 style="height:150px;width:100%;object-fit:cover;border-radius:10px;">

                            <c:if test="${v.quantityInStock le 0}">
                                <span class="out-stock-label">OUT OF STOCK</span>
                            </c:if>
                        </div>

                        <h5 class="mt-3 fw-bold">${v.name}</h5>
                        <p class="text-success fw-bold">₹ ${v.price}/kg</p>
                        <span class="badge bg-danger">
                            Save ${v.discount}%
                        </span>
                    </div>
                </div>
                <c:set var="count" value="${count + 1}"/>
            </c:if>
        </c:forEach>
    </div>

    <!-- ================= FRESHLY ARRIVED ================= -->
    <h2 class="section-title">Freshly Arrived Today</h2>

    <div class="row mt-3">
        <c:forEach var="v" items="${vegList}">
            <div class="col-md-3 mb-4">
                <div class="card p-3 veg-card">

                    <div class="out-container">
                        <img src="${pageContext.request.contextPath}/img/Products/${v.pImage}"
                             class="product-img ${v.quantityInStock le 0 ? 'out-of-stock-img' : ''}"
                             style="height:150px;width:100%;object-fit:cover;border-radius:10px;">

                        <c:if test="${v.quantityInStock le 0}">
                            <span class="out-stock-label">OUT OF STOCK</span>
                        </c:if>
                    </div>

                    <h6 class="mt-3 fw-bold">${v.name}</h6>
                    <p class="text-muted">Fresh stock added today</p>
                </div>
            </div>
        </c:forEach>
    </div>

</div>

<jsp:include page="footer.jsp"/>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

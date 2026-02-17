<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>VegMart | Category Products</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background: #eaffea !important;
            font-family: 'Segoe UI', sans-serif;
        }

        .sidebar-box {
            background: white;
            padding: 18px;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            min-height: 350px;
        }

        .sidebar-box a {
            display: block;
            padding: 10px 12px;
            text-decoration: none;
            color: #333;
            margin-bottom: 6px;
            border-radius: 6px;
        }

        .sidebar-box a.active {
            background: #2e8b57;
            color: white;
        }

        .product-card {
            background: white;
            border-radius: 12px;
            padding: 18px;
            min-height: 460px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.12);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .product-img {
            height: 180px;
            width: 100%;
            object-fit: cover;
            border-radius: 10px;
        }

        .desc-short, .desc-full {
            font-size: 14px;
            color: #444;
        }

        .desc-full { display: none; }

        .read-more {
            color: #2e8b57;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
        }

        .cart-btn, .price-btn {
            background: #2e8b57 !important;
            color: white !important;
        }

        .discount-label {
            font-size: 13px;
            font-style: italic;
        }

        .out-container { position: relative; }

        .out-of-stock-img {
            opacity: 0.35;
            filter: grayscale(100%);
        }

        .out-stock-label {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: rgba(220, 53, 69, 0.9);
            color: white;
            padding: 6px 14px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: bold;
        }

        .disabled-btn {
            background: #9e9e9e !important;
            color: white !important;
            pointer-events: none;
        }
        .btn-fixed {
            height: 45px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 15px;
        }
    </style>
</head>

<body>

<jsp:include page="header.jsp"/>

<div style="background:#eaffea; min-height:100vh; padding-top:10px;">
<div class="container mt-4">
    <div class="row">

        <!-- ================= SIDEBAR ================= -->
        <div class="col-md-3">
            <div class="sidebar-box">
                <h5 class="fw-bold mb-3">All Categories</h5>

                <c:forEach var="c" items="${allCategories}">
                    <a href="${pageContext.request.contextPath}/categoryProducts?catId=${c.categoryId}"
                       class="${c.categoryId == category.categoryId ? 'active' : ''}">
                        ${c.categoryName}
                    </a>
                </c:forEach>
            </div>
        </div>

        <!-- ================= PRODUCT GRID ================= -->
        <div class="col-md-9">
            <h3 class="fw-bold text-success mb-4">${category.categoryName}</h3>

            <c:if test="${empty products}">
                <div class="text-center mt-5">
                    <h4>No products available</h4>
                    <p>Please check other categories.</p>
                </div>
            </c:if>

            <c:if test="${not empty products}">
                <div class="row g-4">
                    <c:forEach var="veg" items="${products}" varStatus="s">

                        <div class="col-md-4">
                            <div class="product-card">

                                <!-- IMAGE -->
                                <div class="out-container">
                                    <img src="${pageContext.request.contextPath}/img/Products/${veg.pImage}"
                                         class="product-img ${veg.quantityInStock <= 0 ? 'out-of-stock-img' : ''}">

                                    <c:if test="${veg.quantityInStock <= 0}">
                                        <span class="out-stock-label">OUT OF STOCK</span>
                                    </c:if>
                                </div>

                                <div>
                                    <h6 class="fw-bold mt-2">${veg.name}</h6>

                                    <p class="desc-short" id="short${s.index}">
                                        ${fn:substring(veg.description, 0, 120)}...
                                    </p>

                                    <p class="desc-full" id="full${s.index}">
                                        ${veg.description}
                                    </p>

                                    <p class="read-more"
                                       onclick="toggleDesc(${s.index})"
                                       id="btn${s.index}">
                                        Read More
                                    </p>
                                </div>

                                <!-- BUTTONS -->
                                <div class="d-flex justify-content-between mt-3">

                                    <c:choose>
                                        <c:when test="${empty sessionScope.userObj || veg.quantityInStock <= 0}">
                                            <button class="btn disabled-btn btn-sm w-50 me-2">
                                                Add to Cart
                                            </button>
                                        </c:when>

                                        <c:otherwise>
                                            <a href="${pageContext.request.contextPath}/add-to-cart?vid=${veg.vegetableId}"
                                               class="btn cart-btn btn-sm w-50 me-2 btn-fixed">
                                                Add to Cart
                                            </a>
                                        </c:otherwise>
                                    </c:choose>

                                    <button class="btn price-btn btn-sm w-50 btn-fixed">
                                        ₹ ${veg.priceAfterDis}
                                        <div class="discount-label text-decoration-line-through">
                                            ₹ ${veg.price}
                                        </div>
                                        <div class="discount-label">
                                            ${veg.discount}% off
                                        </div>
                                    </button>
                                </div>

                            </div>
                        </div>

                    </c:forEach>
                </div>
            </c:if>

        </div>
    </div>
</div>
</div>

<script>
    function toggleDesc(i) {
        let shortText = document.getElementById("short" + i);
        let fullText = document.getElementById("full" + i);
        let btn = document.getElementById("btn" + i);

        if (fullText.style.display === "none") {
            fullText.style.display = "block";
            shortText.style.display = "none";
            btn.innerText = "Read Less";
        } else {
            fullText.style.display = "none";
            shortText.style.display = "block";
            btn.innerText = "Read More";
        }
    }
</script>

<jsp:include page="footer.jsp"/>

</body>
</html>

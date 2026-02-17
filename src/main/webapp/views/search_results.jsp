<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>VegMart | Search Results</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
        background: #eaffea !important;
         }
        .product-card {
            background: white; border-radius: 12px; padding: 18px;
            min-height: 460px; box-shadow: 0 4px 12px rgba(0,0,0,0.12);
            display: flex; flex-direction: column; justify-content: space-between;
        }
        .product-img { height: 180px; width: 100%; object-fit: cover; border-radius: 10px; }
        .out-container { position: relative; }
        .out-of-stock-img { opacity: 0.35; filter: grayscale(100%); }
        .out-stock-label {
            position: absolute; top: 50%; left: 50%;
            transform: translate(-50%, -50%);
            background: rgba(220,53,69,0.9); color: white;
            padding: 6px 14px; border-radius: 8px;
            font-size: 14px; font-weight: bold;
        }
        .desc-short, .desc-full { font-size: 14px; color: #444; }
        .desc-full { display: none; }
        .read-more {
            color: #2e8b57; cursor: pointer; font-weight: 600;
            margin-top: -14px; font-size: 14px;
        }
        .cart-btn, .price-btn {
            background: #2e8b57 !important; color: white !important;
        }
        .btn-fixed {
            height: 45px; display: flex;
            align-items: center; justify-content: center;
            white-space: nowrap;
        }
        .disabled-btn {
            background: #9e9e9e !important; color: white !important;
            pointer-events: none; border: none;
        }
        .discount-label { font-size: 13px; font-style: italic; color: white; }
    </style>
</head>
<body>

<jsp:include page="header.jsp"/>

<div class="container mt-4">

    <h3 class="fw-bold text-success mb-4">
        Search Results for: "<c:out value='${keyword}'/>"
    </h3>

    <c:if test="${empty searchResult}">
        <p class="text-center text-danger fs-4">No vegetables found!</p>
    </c:if>

    <div class="row g-4">
        <c:forEach var="veg" items="${searchResult}" varStatus="loop">

            <div class="col-md-3">
                <div class="product-card">

                    <!-- IMAGE -->
                    <div class="out-container">
                        <img src="${pageContext.request.contextPath}/img/Products/${veg.pImage}"
                             class="product-img ${veg.quantityInStock <= 0 ? 'out-of-stock-img' : ''}">
                        <c:if test="${veg.quantityInStock <= 0}">
                            <span class="out-stock-label">OUT OF STOCK</span>
                        </c:if>
                    </div>

                    <!-- DETAILS -->
                    <div>
                        <h6 class="fw-bold mt-2">${veg.name}</h6>
                        <p class="desc-short" id="short${loop.index}">
                            ${fn:substring(veg.description, 0, 120)}...
                        </p>
                        <p class="desc-full" id="full${loop.index}">
                            ${veg.description}
                        </p>
                        <p class="read-more"
                           onclick="toggleDesc(${loop.index})"
                           id="btn${loop.index}">Read More</p>
                    </div>

                    <!-- BUTTONS -->
                    <div class="d-flex justify-content-between mt-3">

                        <c:choose>
                            <c:when test="${empty sessionScope.userObj}">
                                <a href="${pageContext.request.contextPath}/user/login"
                                   class="btn disabled-btn btn-sm w-50 me-2 btn-fixed">
                                    Add to Cart
                                </a>
                            </c:when>
                            <c:when test="${veg.quantityInStock <= 0}">
                                <button class="btn disabled-btn btn-sm w-50 me-2 btn-fixed">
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
                            &#8377;${veg.priceAfterDis}/-
                            <span class="discount-label" style="text-decoration:line-through;">
                                &#8377;${veg.price}
                            </span>
                            <span class="discount-label">${veg.discount}% off</span>
                        </button>

                    </div>
                </div>
            </div>

        </c:forEach>
    </div>
</div>

<script>
function toggleDesc(i) {
    let shortText = document.getElementById("short" + i);
    let fullText  = document.getElementById("full" + i);
    let btn       = document.getElementById("btn" + i);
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
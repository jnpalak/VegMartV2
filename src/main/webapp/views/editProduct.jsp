<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Product | Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet"/>

    <style>
        body {
            background: #eaffea !important;
        }
        .edit-box {
            max-width: 700px;
            min-height: 600px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }
        .prod-img {
            height: 80px;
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

<div class="edit-box">
    <h3 class="text-center text-success fw-bold mb-4">Edit Product</h3>

    <form action="${pageContext.request.contextPath}/updateProduct"
          method="post"
          enctype="multipart/form-data">

        <!-- Product ID -->
        <input type="hidden" name="pid" value="${product.vegetableId}"/>

        <!-- Title -->
        <label class="fw-bold">Enter Title</label>
        <input type="text"
               name="title"
               value="${product.name}"
               class="form-control mb-3"
               required/>

        <!-- Description -->
        <label class="fw-bold">Enter Description</label>
        <textarea name="description"
                  class="form-control mb-3"
                  rows="5"
                  required>${product.description}</textarea>

        <!-- Category -->
        <label class="fw-bold">Select Category</label>
        <select name="categoryId" class="form-control mb-3" required>
            <c:forEach var="c" items="${catList}">
                <option value="${c.categoryId}"
                        <c:if test="${c.categoryId == product.category.categoryId}">
                            selected
                        </c:if>>
                    ${c.categoryName}
                </option>
            </c:forEach>
        </select>

        <!-- Price -->
        <label class="fw-bold">Enter Price</label>
        <input type="number"
               name="price"
               value="${product.price}"
               class="form-control mb-3"
               required/>

        <!-- Stock -->
        <label class="fw-bold">Enter Stock</label>
        <input type="number"
               name="stock"
               value="${product.quantityInStock}"
               class="form-control mb-3"
               required/>

        <!-- Image -->
        <label class="fw-bold">Product Image</label>
        <div class="mb-3">
            <img src="${pageContext.request.contextPath}/img/Products/${product.pImage}"
                 class="prod-img mb-2"/>
            <input type="file" name="image" class="form-control"/>
        </div>

        <!-- Submit -->
        <div class="text-center mt-4">
            <button class="btn btn-success px-4">
                Update Product
            </button>
            &nbsp;&nbsp;
            <a href="javascript:history.back()"
               class="btn btn-outline-success px-4">
                Back
            </a>
        </div>
    </form>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>

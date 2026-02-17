<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | VegMart</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background:#eaffea !important;
            min-height:100vh;
        }
        .dash-card {
            border-radius:14px;
            transition:.25s;
        }
        .dash-card:hover {
            transform:translateY(-6px);
            box-shadow:0 8px 20px rgba(0,0,0,.15);
        }
        .custom-header {
            background:#43a047;
            color:white;
        }
    </style>
</head>

<body>

<!-- ================= AUTH CHECK ================= -->
<c:if test="${empty sessionScope.userObj}">
    <c:redirect url="/user/login"/>
</c:if>

<c:if test="${sessionScope.userObj.userType eq 'normal'}">
    <c:redirect url="/user/login"/>
</c:if>

<!-- ================= HEADER ================= -->
<jsp:include page="header.jsp"/>

<div class="d-flex">

    <!-- ================= SIDEBAR ================= -->
    <div style="width:230px;background:#1b5e20;min-height:100vh;padding:20px 0;">
        <ul class="nav flex-column px-3">

            <li class="nav-item mb-3">
                <a class="nav-link text-white fw-semibold"
                   href="${pageContext.request.contextPath}/admin/dashboard">
                    <i class="fa fa-dashboard me-2"></i> Dashboard
                </a>
            </li>

            <li class="nav-item mb-3">
                <a class="nav-link text-white"
                   data-bs-toggle="modal"
                   data-bs-target="#add-product-modal">
                    <i class="fa fa-plus-square me-2"></i> Add Product
                </a>
            </li>

            <li class="nav-item mb-3">
                <a class="nav-link text-white"
                   data-bs-toggle="modal"
                   data-bs-target="#add-category-modal">
                    <i class="fa fa-list me-2"></i> Add Category
                </a>
            </li>

            <li class="nav-item mb-3">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/admin/products">
                    <i class="fa fa-book me-2"></i> View Products
                </a>
            </li>

            <li class="nav-item mb-3">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/admin/orders">
                    <i class="fa fa-shopping-bag me-2"></i> Orders
                </a>
            </li>

            <li class="nav-item mb-3">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/admin/users">
                    <i class="fa fa-users me-2"></i> Users
                </a>
            </li>

            <li class="nav-item mb-3">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/admin/addAdmin">
                    <i class="fa fa-user-plus me-2"></i> Add Admin
                </a>
            </li>

            <li class="nav-item mb-3">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/profile">
                    <i class="fa fa-user-circle me-2"></i> Profile
                </a>
            </li>

            <li class="nav-item mb-3">
                <a class="nav-link text-white"
                   href="${pageContext.request.contextPath}/user/logout">
                    <i class="fa fa-sign-out me-2"></i> Logout
                </a>
            </li>
        </ul>
    </div>

    <!-- ================= MAIN CONTENT ================= -->
    <div class="container py-4" style="flex-grow:1;">

        <h2 class="fw-bold mb-4">Admin Dashboard</h2>

        <div class="row g-4">

            <!-- Add Product -->
            <div class="col-md-4">
                <div class="card p-4 text-center dash-card"
                     data-bs-toggle="modal"
                     data-bs-target="#add-product-modal">
                    <i class="fa fa-plus-circle fa-3x mb-2 text-success"></i>
                    <h5 class="fw-bold">Add Product</h5>
                </div>
            </div>

            <!-- Add Category -->
            <div class="col-md-4">
                <div class="card p-4 text-center dash-card"
                     data-bs-toggle="modal"
                     data-bs-target="#add-category-modal">
                    <i class="fa fa-tags fa-3x mb-2 text-success"></i>
                    <h5 class="fw-bold">Add Category</h5>
                </div>
            </div>

            <!-- View Products -->
            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/admin/products" class="text-decoration-none">
                    <div class="card p-4 text-center dash-card">
                        <i class="fa fa-box-open fa-3x mb-2 text-success"></i>
                        <h5 class="fw-bold text-dark">View Products</h5>
                    </div>
                </a>
            </div>

            <!-- ORDERS -->
                        <div class="col-md-4">
                            <a href="${pageContext.request.contextPath}/admin/orders" class="text-decoration-none">
                                <div class="card shadow-sm p-4 text-center dash-card">
                                    <i class="fa fa-shopping-cart fa-3x mb-2" style="color:#43a047;"></i>
                                    <h5 class="fw-bold text-dark">Orders</h5>
                                </div>
                            </a>
                        </div>

                        <!-- USERS -->
                        <div class="col-md-4">
                            <a href="${pageContext.request.contextPath}/admin/users" class="text-decoration-none">
                                <div class="card shadow-sm p-4 text-center dash-card">
                                    <i class="fa fa-users fa-3x mb-2" style="color:#43a047;"></i>
                                    <h5 class="fw-bold text-dark">Users</h5>
                                </div>
                            </a>
                        </div>

                         <!-- Add Admin -->
                                    <div class="col-md-4">
                                        <a href="${pageContext.request.contextPath}/admin/addAdmin" class="text-decoration-none">
                                            <div class="card shadow-sm p-4 text-center dash-card">
                                                <i class="fa fa-user-plus fa-3x mb-2" style="color:#43a047;"></i>
                                                <h5 class="fw-bold text-dark">Add Admin</h5>
                                            </div>
                                        </a>
                                    </div>

                    </div>

                    <style>
                    .dash-card {
                        border-radius: 14px;
                        transition: all 0.25s ease-in-out;
                        background: #ffffff;
                    }
                    .dash-card:hover {
                        transform: translateY(-6px);
                        box-shadow: 0 8px 20px rgba(0,0,0,0.15);
                    }
                    </style>
            </body>
            <br>
            <br>

<!-- ================= ADD CATEGORY MODAL ================= -->
<div class="modal fade" id="add-category-modal">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">

            <div class="modal-header custom-header">
                <h5 class="modal-title">Fill Category Details</h5>
                <button class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <form action="${pageContext.request.contextPath}/admin/add-category"
                      method="post"
                      enctype="multipart/form-data">

                    <input type="text" class="form-control mb-3"
                           name="catTitle" placeholder="Category Name" required>

                    <textarea class="form-control mb-3"
                              name="catDescription"
                              placeholder="Category Description"
                              style="height:200px" required></textarea>

                    <input type="file" class="form-control mb-3"
                           name="cImage" required>

                    <div class="text-center">
                        <button class="btn btn-outline-success">Add Category</button>
                        <button type="button" class="btn btn-secondary"
                                data-bs-dismiss="modal">Close</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- ================= ADD PRODUCT MODAL ================= -->
<div class="modal fade" id="add-product-modal">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">

            <div class="modal-header custom-header">
                <h5 class="modal-title">Fill Product Details</h5>
                <button class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <form action="${pageContext.request.contextPath}/admin/add-product"
                      method="post"
                      enctype="multipart/form-data">

                    <input type="text" class="form-control mb-3"
                           name="proTitle" placeholder="Product Name" required>

                    <textarea class="form-control mb-3"
                              name="proDescription"
                              placeholder="Description" required></textarea>

                    <select class="form-select mb-3" name="categoryOption" required>
                        <option value="">Select Category</option>
                        <c:forEach var="c" items="${catList}">
                            <option value="${c.categoryId}">
                                ${c.categoryName}
                            </option>
                        </c:forEach>
                    </select>

                    <input type="number" class="form-control mb-3"
                           name="proPrice" placeholder="Price" required>

                    <input type="number" class="form-control mb-3"
                           name="proStock" placeholder="Stock" required>

                    <input type="number" class="form-control mb-3"
                           name="proDis" placeholder="Discount" required>

                    <input type="file" class="form-control mb-3"
                           name="pPic" required>

                    <div class="text-center">
                        <button class="btn btn-outline-success">Submit</button>
                        <button type="button" class="btn btn-secondary"
                                data-bs-dismiss="modal">Close</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

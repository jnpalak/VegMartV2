<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Profile | VegMart</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background: #eaffea !important;
            font-family: "Segoe UI", sans-serif;
        }
        .main-container {
            max-width: 1100px;
            margin: 40px auto;
        }
        .card-box {
            background: white;
            padding: 25px 30px;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }
        .section-title {
            font-size: 20px;
            font-weight: 700;
            color: #2e7d32;
            margin-bottom: 15px;
            border-left: 4px solid #2e7d32;
            padding-left: 10px;
        }
        .profile-icon-circle {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            background: #c8e6c9;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto;
        }
        .profile-icon {
            font-size: 50px;
            color: #2e7d32;
        }
        .profile-name {
            margin-top: 8px;
            font-size: 22px;
            font-weight: 700;
            color: #2e7d32;
            text-align: center;
        }
    </style>
</head>

<body>

<!-- ================= LOGIN CHECK ================= -->
<c:if test="${empty sessionScope.userObj}">
    <c:set var="msg" value="Please login first" scope="session"/>
    <c:redirect url="login.jsp"/>
</c:if>

<jsp:include page="header.jsp"/>

<!-- ================= MESSAGES ================= -->
<c:if test="${not empty sessionScope.error}">
    <div class="alert alert-danger text-center">
        ${sessionScope.error}
    </div>
    <c:remove var="error" scope="session"/>
</c:if>

<c:if test="${not empty sessionScope.success}">
    <div class="alert alert-success text-center">
        ${sessionScope.success}
    </div>
    <c:remove var="success" scope="session"/>
</c:if>

<!-- ================= PROFILE CONTENT ================= -->
<div class="main-container">
    <div class="row justify-content-center">

        <div class="col-md-8 col-lg-6">
            <div class="card-box">

                <!-- PROFILE ICON -->
                <div class="text-center mb-3">
                    <div class="profile-icon-circle">
                        <i class="bi bi-person-fill profile-icon"></i>
                    </div>
                    <div class="profile-name">
                        ${sessionScope.userObj.name}
                    </div>
                </div>

                <h5 class="section-title">Profile Details</h5>

                <form action="${pageContext.request.contextPath}/user/update-profile"
                      method="post">

                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <input type="text" class="form-control"
                               name="name"
                               value="${sessionScope.userObj.name}" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Mobile Number</label>
                        <input type="text" class="form-control"
                               name="mobile"
                               value="${sessionScope.userObj.mobile}" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="text" class="form-control" name="email"
                               value="${sessionScope.userObj.email}" readonly>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Address</label>
                        <textarea class="form-control"
                                  name="address"
                                  rows="2" required>${sessionScope.userObj.address}</textarea>
                    </div>

                    <button class="btn btn-success w-100">
                        Update Profile
                    </button>

                    <div class="text-center mt-4">
                        <a href="javascript:history.back()"
                           class="btn btn-outline-success px-4">
                            Back
                        </a>
                    </div>
                </form>

            </div>
        </div>

    </div>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>

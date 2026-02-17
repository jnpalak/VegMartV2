<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About | VegMart</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/bootstrap.min.css">

    <!-- Common CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/vegmart.css">

    <!-- About Page CSS -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/resources/css/about.css">
</head>

<body>

<!-- Header -->
<jsp:include page="header.jsp" />

<div class="page-bg">
    <div class="container mt-5 mb-5">

        <div class="about-box">

            <h3 class="heading">About VegMart</h3>
            <div class="underline"></div>

            <p class="mt-4">
                VegMart is a simple and convenient online vegetable shopping platform.
                Our goal is to make buying fresh vegetables easy, quick, and affordable.
                We focus on providing clean, hygienic, and fresh produce directly sourced
                from trusted farmers and local markets.
            </p>

            <p>
                We started VegMart to solve a small but common problem—finding fresh
                vegetables without spending too much time outside. Over time, VegMart
                has grown into a platform that helps people save time, avoid queues,
                and get their daily essentials delivered at their doorstep.
            </p>

            <h5 class="mt-4">What We Offer</h5>
            <ul>
                <li>Fresh vegetables delivered to your home</li>
                <li>Affordable pricing and discounts</li>
                <li>Easy browsing by category</li>
                <li>Simple add-to-cart and checkout process</li>
            </ul>

            <h5 class="mt-4">Our Vision</h5>
            <p>
                To provide fresh vegetables to every home with just one click —
                making everyday shopping easier and stress-free.
            </p>

            <h5 class="mt-4">Contact Us</h5>
            <p>
                Email: vegmart.support@gmail.com <br>
                Phone: +91 98765 43210
            </p>

        </div>

    </div>
</div>

<!-- Footer -->
<jsp:include page="footer.jsp" />

<!-- Bootstrap JS -->
<script src="${pageContext.request.contextPath}/resources/js/bootstrap.bundle.min.js"></script>

</body>
</html>

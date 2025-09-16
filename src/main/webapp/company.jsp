<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Jobs</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .navbar .nav-link {
            color: #ffffff !important;   /* oq rang */
            font-weight: 500;
        }
        .navbar .nav-link:hover {
            color: #0d6efd !important;   /* hoverda moviy */
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <!-- Chap tomonda -->
        <a class="navbar-brand fw-bold text-white" href="company-cabinet">Home</a>

        <!-- Responsive toggle -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- O‘ng tomonda -->
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="sign-up">Sign Up</a></li>
                <li class="nav-item"><a class="nav-link" href="sign-in">Sign In</a></li>
                <li class="nav-item"><a class="nav-link" href="profile">Profile</a></li>
                <li class="nav-item"><a class="nav-link" href="create-job">Create Job</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Content -->
<div class="container mt-4">
    <h2 class="mb-3">Available Jobs</h2>
    <div class="list-group">
        <c:forEach var="j" items="${jobs}">
            <a href="job?id=${j.id}" class="list-group-item list-group-item-action">
                <c:out value="${j.title}" />
            </a>
        </c:forEach>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

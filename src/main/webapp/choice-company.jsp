<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Company Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f4f6f9;
            font-family: Arial, sans-serif;
        }
        .company-card {
            max-width: 900px;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        }
        .company-name {
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 10px;
        }
        .company-info {
            font-size: 16px;
            margin-bottom: 8px;
            color: #555;
        }
        .job-card {
            background: #fff;
            border-radius: 12px;
            padding: 18px;
            margin-bottom: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .job-title {
            font-size: 18px;
            font-weight: bold;
            color: #007bff;
            margin-bottom: 6px;
        }
        .job-info {
            font-size: 14px;
            color: #666;
            margin-bottom: 6px;
        }
        .respond-btn {
            display: inline-block;
            background: #28a745;
            color: white !important;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 14px;
            text-decoration: none;
        }
        .respond-btn:hover {
            background: #218838;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <!-- Left links -->
        <ul class="navbar-nav me-auto">
            <li class="nav-item">
                <a class="nav-link" href="user-cabinet">Home</a>
            </li>
        </ul>

        <!-- Right links -->
        <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link" href="sign-up">Sign Up</a></li>
            <li class="nav-item"><a class="nav-link" href="sign-in">Sign In</a></li>
            <li class="nav-item"><a class="nav-link" href="upload">Upload Resume</a></li>
            <li class="nav-item"><a class="nav-link" href="user-profile">Profile</a></li>
        </ul>
    </div>
</nav>

<!-- Company Info -->
<div class="company-card">
    <div class="company-name"><c:out value="${company.name}"/></div>
    <div class="company-info"><strong>Address:</strong> <c:out value="${company.address}"/></div>
    <div class="company-info"><strong>Email:</strong> <c:out value="${company.email}"/></div>
    <div class="company-info"><strong>Description:</strong> <c:out value="${company.description}"/></div>

    <!-- Jobs of this company -->
    <h4 class="mt-4">Vacancies</h4>
    <c:forEach var="j" items="${company.jobs}">
        <div class="job-card">
            <div class="job-title"><c:out value="${j.title}"/></div>
            <div class="job-info"><strong>Experience:</strong> <c:out value="${j.experience}"/></div>
            <div class="job-info"><strong>Job Type:</strong> <c:out value="${j.jobType}"/></div>
            <div class="job-info"><strong>Salary:</strong> <c:out value="${j.salary}"/></div>
            <a class="respond-btn" href="choice-job?id=${j.id}">View Job</a>
        </div>
    </c:forEach>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

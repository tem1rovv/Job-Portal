<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Job Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f4f6f9;
            font-family: Arial, sans-serif;
        }
        .job-card {
            max-width: 700px;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        }
        .job-card h2 {
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 15px;
        }
        .job-info {
            font-size: 16px;
            margin-bottom: 10px;
            color: #555;
        }
        .company-link, .respond-btn {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 6px;
        }
        .company-link {
            background: #007bff;
            color: white;
        }
        .company-link:hover {
            background: #0056b3;
        }
        .respond-btn {
            background: #28a745;
            color: white;
            margin-left: 10px;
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

<!-- Job Card -->
<div class="job-card">
    <h2><c:out value="${job.title}"/></h2>
    <div class="job-info"><strong>Salary:</strong> <c:out value="${job.salary}"/></div>
    <div class="job-info"><strong>Job Type:</strong> <c:out value="${job.jobType}"/></div>
    <div class="job-info"><strong>Location:</strong> <c:out value="${job.location}"/></div>
    <div class="job-info"><strong>Description:</strong> <c:out value="${job.description}"/></div>
    <div class="job-info"><strong>Experience:</strong> <c:out value="${job.experience}"/></div>
    <div class="job-info"><strong>Skills:</strong> <c:out value="${job.skill}"/></div>
    <a class="company-link" href="choice-company?id=${job.company.id}">
        <c:out value="${job.company.name}"/>
    </a>
    <a class="respond-btn" href="apply-job?id=${job.id}">Respond</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

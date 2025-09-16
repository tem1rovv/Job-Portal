<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Applications</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f9;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #000;
            padding: 12px 25px;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin: 0 12px;
            font-size: 15px;
            transition: color 0.3s;
        }

        .navbar a:hover {
            color: #ffdd57;
        }

        .left-links, .right-links {
            display: flex;
            align-items: center;
        }

        /* Tabs */
        .tabs {
            display: flex;
            justify-content: center;
            background: #fff;
            padding: 12px 0;
            border-bottom: 1px solid #ddd;
        }

        .tabs a {
            margin: 0 15px;
            text-decoration: none;
            color: #555;
            font-weight: bold;
            padding-bottom: 5px;
            border-bottom: 3px solid transparent;
            transition: color 0.3s, border-color 0.3s;
        }

        .tabs a:hover {
            color: #007bff;
        }

        .tabs a.active {
            color: #007bff;
            border-color: #007bff;
        }

        /* Job list */
        .job-list {
            max-width: 900px;
            margin: 20px auto;
            padding: 0 20px;
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
        }

        .job-card {
            background: white;
            border-radius: 12px;
            padding: 18px;
            width: calc(50% - 20px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .job-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.15);
        }

        .job-title {
            font-size: 18px;
            font-weight: bold;
            color: #007bff;
            margin-bottom: 6px;
        }

        .job-title a {
            text-decoration: none;
            color: #007bff;
        }

        .job-title a:hover {
            text-decoration: underline;
        }

        .job-company {
            font-size: 15px;
            font-weight: bold;
            color: #333;
            margin-bottom: 6px;
        }

        .job-company a {
            text-decoration: none;
            color: #555;
        }

        .job-company a:hover {
            color: #007bff;
        }

        .job-info {
            font-size: 14px;
            color: #666;
            margin-bottom: 6px;
        }

        @media (max-width: 768px) {
            .job-card {
                width: 100%;
            }
        }
    </style>
</head>
<body>

<div class="navbar">
    <div class="left-links">
        <a href="user-cabinet">Home</a>
    </div>
    <div class="right-links">
        <a href="sign-up">Sign Up</a>
        <a href="sign-in">Sign In</a>
        <a href="upload">Upload Resume</a>
        <a href="user-profile">Profile</a>
    </div>
</div>

<!-- Tabs -->
<div class="tabs">
    <a href="application?type=all" class="${param.type == 'all' || param.type == null ? 'active' : ''}">All</a>
    <a href="application?type=hired" class="${param.type == 'hired' ? 'active' : ''}">Invitation</a>
    <a href="application?type=applied" class="${param.type == 'applied' ? 'active' : ''}">Pending</a>
    <a href="application?type=interview" class="${param.type == 'interview' ? 'active' : ''}">Interview</a>
    <a href="application?type=rejected" class="${param.type == 'rejected' ? 'active' : ''}">Rejected</a>
</div>

<div class="job-list">
    <c:forEach var="j" items="${jobs}">
        <div class="job-card">
            <div class="job-title"><a href="choice-job?id=${j.id}"><c:out value="${j.title}"/></a></div>
            <div class="job-company"><a href="choice-company?id=${j.company.id}"><c:out value="${j.company.name}"/></a></div>
            <div class="job-info"><strong>Experience:</strong> <c:out value="${j.experience}"/></div>
            <div class="job-info"><strong>Location:</strong> <c:out value="${j.location}"/></div>
        </div>
    </c:forEach>
</div>

</body>
</html>

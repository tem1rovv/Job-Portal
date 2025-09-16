<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Job Portal</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            display: flex;
            flex-direction: column;
            height: 100vh;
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

        /* Layout */
        .content {
            flex: 1;
            display: flex;
        }

        /* Applications (left) */
        .applications {
            flex: 1;
            background: #fff;
            border-right: 1px solid #ddd;
            padding: 20px;
        }

        .applications a {
            display: block;
            font-size: 16px;
            font-weight: bold;
            color: #007bff;
            text-decoration: none;
        }

        .applications a:hover {
            color: #0056b3;
        }

        /* Vacancy list (right) */
        .vacancy-list {
            flex: 3;
            overflow-y: auto;
            padding: 20px;
        }

        .job-card {
            background: white;
            border-radius: 12px;
            padding: 18px;
            margin-bottom: 15px;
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
            margin-bottom: 8px;
        }

        .job-company {
            font-size: 15px;
            font-weight: bold;
            color: #333;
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
            padding: 8px 14px;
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


<%--<form action="search-job" method="post" style="display: flex; justify-content: center; margin: 20px 0;">--%>
<%--    <input name="job" type="text" placeholder="Profession, Company or Location"--%>
<%--           style="--%>
<%--                width: 400px;--%>
<%--                padding: 10px 15px;--%>
<%--                border-radius: 25px 0 0 25px;--%>
<%--                border: 1px solid #ccc;--%>
<%--                outline: none;--%>
<%--                font-size: 14px;--%>
<%--            "--%>
<%--           onfocus="this.style.borderColor='#007bff';"--%>
<%--           onblur="this.style.borderColor='#ccc';">--%>
<%--    <button type="submit"--%>
<%--            style="--%>
<%--                padding: 10px 20px;--%>
<%--                border: none;--%>
<%--                border-radius: 0 25px 25px 0;--%>
<%--                background: #007bff;--%>
<%--                color: white;--%>
<%--                font-weight: bold;--%>
<%--                cursor: pointer;--%>
<%--                transition: background 0.3s;--%>
<%--            "--%>
<%--            onmouseover="this.style.background='#0056b3';"--%>
<%--            onmouseout="this.style.background='#007bff';">--%>
<%--        Search--%>
<%--    </button>--%>
<%--</form>--%>

<div class="content">
    <div class="applications">
        <a href="application">Applications</a>
    </div>

    <div class="vacancy-list">
        <c:forEach var="c" items="${company}">
            <c:forEach var="j" items="${c.jobs}">
                <div class="job-card">
                    <div class="job-title"><a href="choice-job?id=${j.id}"><c:out value="${j.title}"/></a></div>
                    <div class="job-company"><a href="choice-company?id=${c.id}"><c:out value="${c.name}"/></a></div>
                    <div class="job-info">Experience: <c:out value="${j.experience}"/></div>
                    <div class="job-info">Location: <c:out value="${j.location}"/></div>
                    <a class="respond-btn" href="apply-job?id=${j.id}">Respond</a>
                </div>
            </c:forEach>
        </c:forEach>
    </div>
</div>

</body>
</html>

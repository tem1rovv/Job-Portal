<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Job Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f6f9;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #2c3e50;
            padding: 15px 40px;
            color: white;
        }
        .navbar .left a,
        .navbar .right a {
            margin: 0 12px;
            text-decoration: none;
            color: white;
            font-weight: bold;
            transition: 0.3s;
        }
        .navbar .left a:hover,
        .navbar .right a:hover {
            color: #f39c12;
        }

        /* Form container */
        .form-container {
            width: 60%;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #2c3e50;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 6px;
            color: #333;
        }
        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            outline: none;
        }
        .form-group input:focus,
        .form-group textarea:focus {
            border-color: #2c3e50;
        }
        button {
            width: 100%;
            background: #2c3e50;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }
        button:hover {
            background: #f39c12;
        }

        /* Applicants list */
        .applicants {
            width: 60%;
            margin: 30px auto;
        }
        .applicant-card {
            background: white;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .applicant-info {
            color: #333;
        }
        .applicant-actions a {
            margin-left: 10px;
            text-decoration: none;
            color: #2c3e50;
            font-weight: bold;
            transition: 0.3s;
        }
        .applicant-actions a:hover {
            color: #f39c12;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <div class="left">
        <a href="company-cabinet">Home</a>
    </div>
    <div class="right">
        <a href="sign-up">Sign up</a>
        <a href="sign-in">Sign in</a>
        <a href="create-job">Create Job</a>
        <a href="profile">Profile</a>
    </div>
</div>

<!-- Job Edit Form -->
<div class="form-container">
    <h2>Edit Job</h2>
    <form action="job" method="post">
        <input name="id" type="hidden" value="${job.id}">

        <div class="form-group">
            <label>Title</label>
            <input name="title" type="text" value="${job.title}" required>
        </div>

        <div class="form-group">
            <label>Job Type</label>
            <input name="jobType" type="text" value="${job.jobType}" required>
        </div>

        <div class="form-group">
            <label>Experience</label>
            <input name="experience" type="text" value="${job.experience}" required>
        </div>

        <div class="form-group">
            <label>Description</label>
            <textarea name="description" rows="3" required>${job.description}</textarea>
        </div>

        <div class="form-group">
            <label>Location</label>
            <input name="location" type="text" value="${job.location}" required>
        </div>

        <div class="form-group">
            <label>Salary</label>
            <input name="salary" type="number" value="${job.salary}" required>
        </div>

        <div class="form-group">
            <label>Skills</label>
            <textarea name="skill" rows="4" required>${job.skill}</textarea>
        </div>

        <div class="form-group">
            <label>Status</label>
            <select name="jobStatus">
                <option value="ACTIVE" <c:if test="${job.jobStatus == 'ACTIVE'}">selected</c:if>>ACTIVE</option>
                <option value="INACTIVE" <c:if test="${job.jobStatus == 'INACTIVE'}">selected</c:if>>INACTIVE</option>
            </select>
        </div>

        <button type="submit">Save</button>
    </form>
</div>

<!-- Applicants List -->
<div class="applicants">
    <h2 style="text-align:center; color:#2c3e50;">Applicants</h2>
    <c:forEach var="a" items="${applicants}">
        <div class="applicant-card">
            <div class="applicant-info">
                <strong><c:out value="${a.name}"/></strong> |
                <c:out value="${a.email}"/>
            </div>
            <div class="applicant-actions">
                <a href="download?id=${a.id}">Download Resume</a>
                <a href="response-user?email=${a.email}&name=${a.name}&id=${job.id}">Respond</a>
            </div>
        </div>
    </c:forEach>
</div>

</body>
</html>

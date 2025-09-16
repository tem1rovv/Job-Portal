<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Company Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .profile-pic {
            position: relative;
            display: inline-block;
            cursor: pointer;
        }
        .profile-pic img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #0d6efd;
        }
        .profile-pic input {
            display: none;
        }
        .overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: rgba(0,0,0,0.6);
            color: #fff;
            text-align: center;
            padding: 5px;
            border-radius: 0 0 50% 50%;
            opacity: 0;
            transition: 0.3s;
        }
        .profile-pic:hover .overlay {
            opacity: 1;
        }
    </style>
</head>
<body class="bg-light">

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold text-white" href="company-cabinet">Home</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link text-white" href="sign-up">Sign Up</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="sign-in">Sign In</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="profile">Profile</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="create-job">Create Job</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Profile Content -->
<div class="container mt-5">
    <h2 class="mb-4">Company Profile</h2>

    <!-- Profile Image -->
    <form id="uploadForm" action="upload-image" method="post" enctype="multipart/form-data" class="mb-4">
        <div class="profile-pic" onclick="document.getElementById('fileInput').click();">
            <img src="download-image?image=${user.profileImage}" alt="Profile Picture" id="profileImage">
            <div class="overlay">Change</div>
            <input type="file" name="profileImage" id="fileInput" accept="image/*" onchange="previewAndSubmit()">
        </div>
    </form>

    <!-- Company Info -->
    <form action="edit-company-profile" method="post" class="card p-4 shadow-sm">
        <input name="email" type="hidden" value="${user.email}">

        <div class="mb-3">
            <label class="form-label">Company Name</label>
            <input name="name" type="text" value="${user.name}" class="form-control">
        </div>

        <div class="mb-3">
            <label class="form-label">Location</label>
            <input name="address" type="text" value="${user.address}" class="form-control">
        </div>

        <div class="mb-3">
            <label class="form-label">Phone Number</label>
            <input name="phoneNumber" type="text" value="${user.phoneNumber}" class="form-control">
        </div>

        <div class="mb-3">
            <label class="form-label">About</label>
            <textarea name="description" class="form-control" rows="3">${user.description}</textarea>
        </div>

        <button type="submit" class="btn btn-primary">Save Changes</button>
    </form>

    <!-- Extra Info -->
    <div class="mt-3">
        <p><strong>Email:</strong> <a href="edit-email?email=${user.email}">${user.email}</a></p>
    </div>
</div>

<script>
    function previewAndSubmit() {
        const fileInput = document.getElementById("fileInput");
        if (fileInput.files && fileInput.files[0]) {
            const reader = new FileReader();
            reader.onload = function(e) {
                document.getElementById("profileImage").src = e.target.result;
            };
            reader.readAsDataURL(fileInput.files[0]);
            document.getElementById("uploadForm").submit();
        }
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

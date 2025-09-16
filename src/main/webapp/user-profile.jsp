<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>User Profile</title>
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

        /* Profile section */
        .container {
            max-width: 600px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .profile-pic {
            position: relative;
            display: inline-block;
            cursor: pointer;
            margin-bottom: 20px;
        }

        .profile-pic img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #ccc;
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

        .container label {
            display: block;
            margin: 10px 0 5px;
            font-weight: bold;
            color: #333;
        }

        .container input {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            margin-bottom: 15px;
        }

        .container button {
            background: #007bff;
            color: white;
            padding: 10px 18px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .container button:hover {
            background: #0056b3;
        }

        .meta {
            margin-top: 20px;
            color: #666;
            font-size: 14px;
        }

        .meta a {
            color: #007bff;
            text-decoration: none;
        }

        .meta a:hover {
            color: #0056b3;
        }
    </style>
</head>
<body>

<!-- Navbar -->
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

<!-- Profile Container -->
<div class="container">

    <!-- Profile Picture Upload -->
    <form id="uploadForm" action="upload-image" method="post" enctype="multipart/form-data">
        <div class="profile-pic" onclick="document.getElementById('fileInput').click();">
            <img src="download-image?image=${user.profileImage}"
                 alt="Profile Picture" id="profileImage">
            <div class="overlay">Change</div>
            <input type="file" name="profileImage" id="fileInput" accept="image/*" onchange="previewAndSubmit()">
        </div>
    </form>

    <!-- User Info -->
    <form action="user-profile" method="post">
        <input name="id" type="hidden" value="${user.id}">
        <label>Name</label>
        <input name="name" type="text" value="${user.name}">
        <label>Birth date</label>
        <input name="birthDate" type="text" value="${user.birthDate}">
        <label>Address</label>
        <input name="address" type="text" value="${user.address}">
        <label>Phone number</label>
        <input name="phoneNumber" type="text" value="${user.phoneNumber}">
        <label>About me</label>
        <textarea name="description" rows="4" style="width:100%; padding:10px; border-radius:6px; border:1px solid #ccc;">${user.description}</textarea>
        <button type="submit">Save</button>
    </form>

    <div class="meta">
        <a href="edit-email?email=${user.email}">${user.email}</a>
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

</body>
</html>

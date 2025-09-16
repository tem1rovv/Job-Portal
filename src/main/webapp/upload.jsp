<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Upload Resume</title>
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

        /* Upload form */
        .upload-container {
            margin: 50px auto;
            max-width: 400px;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            text-align: center;
        }

        .upload-container input[type="file"] {
            margin-bottom: 15px;
        }

        .upload-container button {
            background: #007bff;
            color: white;
            padding: 10px 18px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .upload-container button:hover {
            background: #0056b3;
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

<!-- Upload form -->
<div class="upload-container">
    <h2>Upload Your Resume</h2>
    <form action="upload" method="post" enctype="multipart/form-data">
        <input name="file" type="file">
        <br>
        <button type="submit">Upload</button>
    </form>
</div>

</body>
</html>

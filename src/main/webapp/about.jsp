<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>About</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f8f9fa;
        }
        .about-section {
            padding: 60px 20px;
            text-align: center;
        }
        .about-section h1 {
            font-weight: bold;
            margin-bottom: 20px;
        }
        .about-section p {
            font-size: 1.1rem;
            color: #555;
            max-width: 800px;
            margin: 0 auto 40px auto;
        }
        .images-row img {
            width: 100%;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        .images-row img:hover {
            transform: scale(1.05);
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <!-- Chapdagi linklar -->
        <ul class="navbar-nav me-auto">
            <li class="nav-item"><a class="nav-link" href="/">Home</a></li>
            <li class="nav-item"><a class="nav-link active" aria-current="page" href="about">About</a></li>
            <li class="nav-item"><a class="nav-link" href="contact">Contact</a></li>
        </ul>

        <!-- O‘ngdagi linklar -->
        <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link" href="sign-up">Sign Up</a></li>
            <li class="nav-item"><a class="nav-link" href="sign-in">Sign In</a></li>
        </ul>
    </div>
</nav>

<!-- About content -->
<div class="about-section">
    <h1>About Us</h1>
    <p>
        Welcome to Job Portal! Our mission is to connect talented people with the right opportunities.
        We believe in creating a simple, fast, and effective platform for both job seekers and employers.
        Whether you are looking for your dream job or hiring top talent, we are here to help.
    </p>

    <!-- Rasmlar -->
    <div class="container">
        <div class="row g-4 justify-content-center images-row">
            <div class="col-md-4 d-flex justify-content-center">
                <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="Team Member 1">
            </div>
            <div class="col-md-4 d-flex justify-content-center">
                <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Team Member 2">
            </div>
            <div class="col-md-4 d-flex justify-content-center">
                <img src="https://randomuser.me/api/portraits/men/56.jpg" alt="Team Member 3">
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

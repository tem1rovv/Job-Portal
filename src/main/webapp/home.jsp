<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
            url('https://images.unsplash.com/photo-1521737604893-d14cc237f11d') no-repeat center center fixed;
            background-size: cover;
            color: #fff;
        }
        .hero {
            height: 90vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
        }
        .hero h1 {
            font-size: 3rem;
            font-weight: bold;
        }
        .hero p {
            font-size: 1.2rem;
            margin-top: 15px;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark bg-opacity-75">
    <div class="container-fluid">
        <!-- Chapdagi linklar -->
        <ul class="navbar-nav me-auto">
            <li class="nav-item"><a class="nav-link" href="/">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="about">About</a></li>
            <li class="nav-item"><a class="nav-link" href="contact">Contact</a></li>
        </ul>

        <!-- O‘ngdagi linklar -->
        <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link" href="sign-up">Sign Up</a></li>
            <li class="nav-item"><a class="nav-link" href="sign-in">Sign In</a></li>
        </ul>
    </div>
</nav>

<!-- Center hero -->
<div class="hero">
    <h1>Welcome to Job Portal</h1>
    <p class="lead">Find your dream job or hire the best talent</p>
    <a href="sign-up" class="btn btn-primary btn-lg mt-3">Get Started</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

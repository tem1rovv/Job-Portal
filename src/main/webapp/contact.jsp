<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Contact</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            padding-top: 70px; /* Navbar ostida content uchun */
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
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

<!-- Content -->
<div class="container mt-5">
    <h1>Contact Us</h1>
    <p>If you have any questions or inquiries, feel free to reach out to us using the form below.</p>

    <form action="send-contact" method="post">
        <div class="mb-3">
            <label for="name" class="form-label">Name</label>
            <input type="text" class="form-control" id="name" name="name" required>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Email</label>
            <input type="email" class="form-control" id="email" name="email" required>
        </div>

        <div class="mb-3">
            <label for="message" class="form-label">Message</label>
            <textarea class="form-control" id="message" name="message" rows="5" required></textarea>
        </div>

        <button type="submit" class="btn btn-primary">Send</button>
    </form>

    <hr>
    <h4>Our Office</h4>
    <p>123 Job Portal Street, City, Country</p>
    <p>Email: abbostemirov12321@gmail.com | Phone: +998 88 589 76 32</p>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

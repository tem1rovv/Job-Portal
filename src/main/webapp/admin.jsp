<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Cabinet</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <!-- Chap tomonda -->
        <a class="navbar-brand fw-bold" href="admin-cabinet">Home</a>

        <!-- Responsive toggle -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- O‘ng tomonda -->
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="sign-up">Sign Up</a></li>
                <li class="nav-item"><a class="nav-link" href="sign-in">Sign In</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Content -->
<div class="container mt-5">
    <h2 class="mb-4">Manage Users</h2>
    <table class="table table-striped table-bordered">
        <thead class="table-dark">
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Password</th>
            <th>Role</th>
            <th>Change Role</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="u" items="${users}">
            <tr>
                <td><c:out value="${u.name}" /></td>
                <td><c:out value="${u.email}" /></td>
                <td><c:out value="${u.password}" /></td>
                <td><c:out value="${u.role}" /></td>
                <td>
                    <form action="admin-cabinet" method="post" class="d-flex">
                        <input type="hidden" name="email" value="${u.email}" />
                        <select name="role" class="form-select me-2">
                            <option value="USER" ${u.role == 'USER' ? 'selected' : ''}>USER</option>
                            <option value="COMPANY" ${u.role == 'COMPANY' ? 'selected' : ''}>Company</option>
                            <option value="ADMIN" ${u.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
                        </select>
                        <button type="submit" class="btn btn-primary">Save</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

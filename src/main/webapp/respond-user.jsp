<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Respond to Applicant</title>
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
            width: 50%;
            margin: 40px auto;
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
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 6px;
            color: #333;
        }
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            outline: none;
        }
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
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

<!-- Respond form -->
<div class="form-container">
    <h2>Respond to Applicant</h2>
    <form action="response-user" method="post">
        <input name="email" type="hidden" value="${email}">
        <input name="name" type="hidden" value="${name}">
        <input name="id" type="hidden" value="${id}">

        <div class="form-group">
            <label>Response Type</label>
            <input name="type" type="text" placeholder="Hired / Rejected / Interview " required>
        </div>

        <div class="form-group">
            <label>Message</label>
            <textarea name="message" placeholder="Write your response message..." required></textarea>
        </div>

        <button type="submit">Send Response</button>
    </form>
</div>

</body>
</html>

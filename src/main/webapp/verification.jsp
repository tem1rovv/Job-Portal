<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Email Verification</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .container {
            background: #fff;
            padding: 25px 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            width: 350px;
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
            color: #333;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 8px;
            outline: none;
            transition: border 0.3s;
            font-size: 14px;
        }

        input[type="text"]:focus {
            border: 1px solid #007bff;
        }

        button {
            background: #007bff;
            color: white;
            border: none;
            padding: 10px 18px;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s;
            font-size: 14px;
        }

        button:hover {
            background: #0056b3;
        }

        .message {
            margin-bottom: 15px;
            color: green;
            font-size: 14px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Email Verification</h2>

    <c:if test="${message != null}">
        <div class="message">
            <c:out value="${message}"/>
        </div>
    </c:if>

    <form action="email-verify" method="post">
        <input name="code" type="text" placeholder="Enter verification code">
        <button type="submit">Submit</button>
    </form>
</div>
</body>
</html>

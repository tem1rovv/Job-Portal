<%--
  Created by IntelliJ IDEA.
  User: Lenovo
  Date: 13/09/2025
  Time: 11:41
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>

<c:forEach var="j" items="${job}">
    <div class="job-card">
        <div class="job-title"><a href="choice-job?id=${j.id}"><c:out value="${j.title}"/></a></div>
        <div class="job-company"><a href="choice-company?id=${j.company.id}"><c:out value="${j.company.name}"/></a></div>
        <div class="job-info">Experience: <c:out value="${j.experience}"/></div>
        <div class="job-info">Location: <c:out value="${j.location}"/></div>
        <a class="respond-btn" href="apply-job?id=${j.id}">Respond</a>
    </div>
</c:forEach>
</body>
</html>

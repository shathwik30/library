<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Authors - Library</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav>
    <a href="/books">📚 Books</a>
    <a href="/authors">✍️ Authors</a>
</nav>
<div class="container">
    <div class="top-bar">
        <h1>✍️ All Authors</h1>
        <a href="/authors/add" class="btn btn-success">+ Add New Author</a>
    </div>

    <table class="table">
        <thead>
            <tr>
                <th>#</th>
                <th>Author Name</th>
                <th>Country</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="author" items="${authors}" varStatus="s">
                <tr>
                    <td>${s.count}</td>
                    <td><strong>${author.name}</strong></td>
                    <td>${author.country}</td>
                    <td><a href="/authors/edit/${author.id}" class="btn btn-edit">✏️ Edit</a></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>

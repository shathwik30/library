<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Books - Library</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav>
    <a href="/books">📚 Books</a>
    <a href="/authors">✍️ Authors</a>
</nav>
<div class="container">
    <div class="top-bar">
        <h1>📚 All Books</h1>
        <a href="/books/add" class="btn btn-primary">+ Add New Book</a>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>
    <c:if test="${not empty country}">
        <div class="alert alert-success">Showing books by authors from: <strong>${country}</strong></div>
    </c:if>

    <table class="table">
        <thead>
            <tr>
                <th>#</th>
                <th>Title</th>
                <th>Genre</th>
                <th>Year</th>
                <th>Author</th>
                <th>Country</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="book" items="${books}" varStatus="s">
                <tr>
                    <td>${s.count}</td>
                    <td><strong>${book.title}</strong></td>
                    <td><span class="badge">${book.genre}</span></td>
                    <td>${book.year}</td>
                    <td>${book.author.name}</td>
                    <td>${book.author.country}</td>
                    <td><a href="/books/edit/${book.id}" class="btn btn-edit">✏️ Edit</a></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>

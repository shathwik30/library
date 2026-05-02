<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<head>
    <title>${book.id == null ? 'Add Book' : 'Edit Book'} - Library</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav>
    <a href="/books">📚 Books</a>
    <a href="/authors">✍️ Authors</a>
</nav>
<div class="container">
    <h1>${book.id == null ? '➕ Add New Book' : '✏️ Edit Book'}</h1>

    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <form:form method="post"
        action="${book.id == null ? '/books/add' : '/books/edit/'.concat(book.id)}"
        modelAttribute="book" class="form-card">

        <div class="form-group">
            <label>Book Title *</label>
            <form:input path="title" class="form-control" placeholder="Enter book title"/>
            <form:errors path="title" cssClass="error-text"/>
        </div>

        <div class="form-group">
            <label>Genre</label>
            <form:input path="genre" class="form-control" placeholder="e.g. Fiction, Thriller"/>
        </div>

        <div class="form-group">
            <label>Publication Year</label>
            <form:input path="year" type="number" class="form-control" placeholder="e.g. 2001"/>
        </div>

        <div class="form-group">
            <label>Author *</label>
            <form:select path="author.id" class="form-control">
                <form:option value="" label="-- Select Author --"/>
                <c:forEach var="author" items="${authors}">
                    <form:option value="${author.id}" label="${author.name} (${author.country})"/>
                </c:forEach>
            </form:select>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-primary">
                ${book.id == null ? 'Add Book' : 'Update Book'}
            </button>
            <a href="/books" class="btn btn-secondary">Cancel</a>
        </div>
    </form:form>
</div>
</body>
</html>

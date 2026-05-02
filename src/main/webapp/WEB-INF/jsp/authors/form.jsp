<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<head>
    <title>${author.id == null ? 'Add Author' : 'Edit Author'} - Library</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav>
    <a href="/books">📚 Books</a>
    <a href="/authors">✍️ Authors</a>
</nav>
<div class="container">
    <h1>${author.id == null ? '➕ Add New Author' : '✏️ Edit Author'}</h1>

    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <form:form method="post"
        action="${author.id == null ? '/authors/add' : '/authors/edit/'.concat(author.id)}"
        modelAttribute="author" class="form-card">

        <div class="form-group">
            <label>Author Name *</label>
            <form:input path="name" class="form-control" placeholder="Enter author name"/>
            <form:errors path="name" cssClass="error-text"/>
        </div>

        <div class="form-group">
            <label>Country</label>
            <form:input path="country" class="form-control" placeholder="e.g. USA, UK"/>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-success">
                ${author.id == null ? 'Add Author' : 'Update Author'}
            </button>
            <a href="/authors" class="btn btn-secondary">Cancel</a>
        </div>
    </form:form>
</div>
</body>
</html>

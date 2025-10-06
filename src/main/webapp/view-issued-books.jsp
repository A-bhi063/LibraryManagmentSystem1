<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="java.util.*, com.library.dao.IssueDAO, com.library.model.IssuedBook" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issued Books</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="dashboard.jsp">Library System</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link" href="dashboard.jsp">Dashboard</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="add-book.jsp">Add Book</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="view-books.jsp">View Books</a>
        </li>
        <li class="nav-item">
          <a class="nav-link active" href="view-issued-books.jsp">Issued Books</a>
        </li>
        <li class="nav-item">
          <a class="nav-link text-danger" href="LogoutServlet">Logout</a>
        </li>
      </ul>
    </div>
  </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-4">Issued Books</h2>

    <!-- Success / Error Messages -->
    <c:if test="${param.msg eq 'returned'}">
        <div class="alert alert-success">Book returned successfully!</div>
    </c:if>
    <c:if test="${param.error eq 'return_failed'}">
        <div class="alert alert-danger">Failed to return the book. Try again!</div>
    </c:if>

    <%
        IssueDAO dao = new IssueDAO();
        List<IssuedBook> issuedBooks = dao.searchIssuedBooks(""); // fetch all initially
   
        request.setAttribute("issuedBooks", issuedBooks);
    %>

    <!-- Issued Books Table -->
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Issue ID</th>
                <th>Book Name</th>
                <th>Student Name</th>
                <th>Issue Date</th>
                <th>Return Date</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="issuedBook" items="${issuedBooks}">
                <tr>
                    <td>${issuedBook.id}</td>
                    <td>${issuedBook.bookName}</td>
                    <td>${issuedBook.studentName}</td>
                    <td>${issuedBook.issueDate}</td>
                    <td>${issuedBook.returnDate}</td>
                    <td>${issuedBook.status}</td>
                    <td>
                        <c:if test="${issuedBook.status eq 'Issued'}">
                            <form action="ReturnBookServlet" method="post" style="display:inline;">
                                <input type="hidden" name="issueId" value="${issuedBook.id}">
                                <button type="submit" class="btn btn-success btn-sm">Return</button>
                            </form>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>

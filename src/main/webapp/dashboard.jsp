<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.*, com.library.dao.UserDAO,com.library.model.User, com.library.dao.IssueDAO, com.library.model.IssuedBook" %>
    <%
    User loggedUser = (User) session.getAttribute("user");
    if(loggedUser == null){
        response.sendRedirect("login.jsp");
        return;
    }
    
 // Fetch all issued books
    IssueDAO issueDAO = new IssueDAO();
    List<IssuedBook> issuedBooks = issueDAO.searchIssuedBooks(""); // fetch all
    request.setAttribute("issuedBooks", issuedBooks);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">Library System</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link" href="addBook.jsp">Add Book</a></li>
        <li class="nav-item"><a class="nav-link" href="viewBooks.jsp">View Books</a></li>
        <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>
<!-- Dashboard Card -->
<div class="container mt-5">
    <div class="card text-center">
        <div class="card-header bg-primary text-white">
            Welcome, <%= loggedUser.getUsername() %>!
        </div>
        <div class="card-body">
            <h5 class="card-title">Library Dashboard</h5>
            <p class="card-text">Manage books, view details, and more.</p>
            <a href="add-book.jsp" class="btn btn-success">Add New Book</a>
            <a href="view-books.jsp" class="btn btn-info text-white">View Books</a>
        </div>
    </div>
 <!-- Search Bar -->
<form action="SearchIssuedBookServlet" method="get" style="margin-bottom: 20px;">
    <input type="text" name="studentName" placeholder="Search by student name" required
           style="padding: 5px; width: 250px; border: 1px solid #ccc; border-radius: 5px;">
    <button type="submit" style="padding: 6px 12px; background-color: #007bff; color: white; border: none; border-radius: 5px;">
        Search
    </button>
</form>

</div>
</body>
</html>


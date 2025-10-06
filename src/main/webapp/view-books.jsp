<%@ page import="java.util.*, com.library.dao.BookDAO, com.library.model.Book" language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Books</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
</head>
<body>



<div class="container mt-5">
<h2 class="mb-4">Available Books</h2>

<%
    BookDAO dao = new BookDAO();
    List<Book> books = dao.getAllBooks();
%>

<table class="table table-striped table-bordered">
  <thead class="table-dark">
    <tr>
      <th>ID</th>
      <th>Title</th>
      <th>Author</th>
      <th>Category</th>
      <th>Quantity</th>
      <th>Actions</th>
    </tr>
  </thead>
  <tbody>
    <% for(Book b : books) { %>
    <tr>
      <td><%= b.getId() %></td>
      <td><%= b.getTitle() %></td>
      <td><%= b.getAuthor() %></td>
      <td><%= b.getCategory() %></td>
      <td><%= b.getQuantity() %></td>
      <td>
        <!-- Edit & Delete Buttons -->
        <a href="editBook.jsp?id=<%=b.getId()%>" class="btn btn-warning btn-sm mb-1">Edit</a>
        <a href="DeleteBookServlet?id=<%=b.getId()%>" class="btn btn-danger btn-sm mb-1">Delete</a>
        
        <!-- Issue Book Form -->
        <form action="IssueBookServlet" method="post" style="display:inline-flex; align-items:center; gap:5px; margin-top:5px;">
          <input type="hidden" name="bookId" value="<%=b.getId()%>"/>
          <input type="text" name="studentName" placeholder="Student Name" class="form-control form-control-sm" required/>
          <input type="hidden" name="bookName" value="<%=b.getTitle()%>"/> <!-- Added hidden bookName -->
          
          <button type="submit" class="btn btn-primary btn-sm">Issue</button>
        </form>
      </td>
    </tr>
    <% } %>
  </tbody>
</table>
</div>


</body>
</html>

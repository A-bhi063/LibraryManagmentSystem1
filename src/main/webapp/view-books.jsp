<%@ page import="java.util.*, com.library.dao.BookDAO, com.library.model.Book" language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Books</title>
</head>
<body>
<h2>Available Books</h2>
<%
    BookDAO dao = new BookDAO();
    List<Book> books = dao.getAllBooks();
%>
<table border="1">
<tr><th>ID</th><th>Title</th><th>Author</th><th>Category</th><th>Qty</th><th>Actions</th></tr>
<% for (Book b : books) { %>
<tr>
  <td><%=b.getId()%></td>
  <td><%=b.getTitle()%></td>
  <td><%=b.getAuthor()%></td>
  <td><%=b.getCategory()%></td>
  <td><%=b.getQuantity()%></td>
  <td>
    <form action="IssueBookServlet" method="post" style="display:inline;">
      <input type="hidden" name="bookId" value="<%=b.getId()%>"/>
      Student: <input type="text" name="studentName" required/>
      <input type="submit" value="Issue"/>
    </form>
  </td>
</tr>
<% } %>
</table>

</body>
</html>
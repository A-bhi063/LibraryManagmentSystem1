<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="com.library.model.User" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
</head>
<body>
<%
    // Get the user object from session
    User loggedUser = (User) session.getAttribute("user");
    
    // If no user is logged in, redirect back to login
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h1>Welcome to Your Dashboard</h1>
<p>Hello, <%= loggedUser.getUsername() %>!</p>

<nav>
    <ul>
        <li><a href="logout.jsp">Logout</a></li>
        <li><a href="view-books.jsp">View Books</a></li>
        <li><a href="add-book.jsp">Add Book</a></li>
    </ul>
</nav>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book</title>
</head>
<body>
<h2>Add Book</h2>
<form action="AddBookServlet" method="post">
 Title: <input type="text" name="title" required/><br/>
 Author: <input type="text" name="author" required/><br/>
 Category: <input type="text" name="category"/><br/>
 Quantity: <input type="number" name="quantity" value="1" min="0"/><br/>
 <input type="submit" value="Add Book"/>
</form>

</body>
</html>
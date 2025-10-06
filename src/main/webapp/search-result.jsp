<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.*, com.library.model.IssuedBook" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>search result</title>
</head>
<body>
<title>Search Results</title>
    <style>
        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: center;
        }
        th {
            background-color: #007bff;
            color: white;
        }
    </style>
</head>
<body>
    <h2>Search Results</h2>
    <%
        List<IssuedBook> issuedBooks = (List<IssuedBook>) request.getAttribute("issuedBooks");
        if (issuedBooks != null && !issuedBooks.isEmpty()) {
    %>
    <table>
        <tr>
            <th>ID</th>
            <th>Book Name</th>
            <th>Student Name</th>
            <th>Issue Date</th>
            <th>Return Date</th>
            <th>Status</th>
        </tr>
        <%
            for (IssuedBook book : issuedBooks) {
        %>
        <tr>
            <td><%=book.getId()%></td>
            <td><%=book.getBookName()%></td>
            <td><%=book.getStudentName()%></td>
            <td><%=book.getIssueDate()%></td>
            <td><%=book.getReturnDate()%></td>
            <td><%=book.getStatus()%></td>
        </tr>
        <%
            }
        %>
    </table>
    <% } else { %>
        <p>No records found for the given student name.</p>
    <% } %>
</body>
</html>
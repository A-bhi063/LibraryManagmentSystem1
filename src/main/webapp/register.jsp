<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - Library Management System</title>
</head>
<body>
<h2>Admin Registration</h2>

    <%-- Display success or error messages --%>
    <%
        String msg = request.getParameter("msg");
        String error = request.getParameter("error");
        if ("registered".equals(msg)) {
    %>
        <p style="color:green;">Registration successful! You can now <a href="login.jsp">login</a>.</p>
    <% 
        } else if ("1".equals(error)) {
    %>
        <p style="color:red;">Registration failed! Username may already exist.</p>
    <% 
        } 
    %>

    <form action="RegisterServlet" method="post">
        <label for="username">Username:</label>
        <input type="text" id="username" name="username" required/><br><br>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required/><br><br>

        <input type="submit" value="Register"/>
    </form>

    <p>Already have an account? <a href="Login.jsp">Login here</a></p>
</body>
</html>
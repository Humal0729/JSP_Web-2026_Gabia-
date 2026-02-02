<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Response Login</title>
</head>
<body>
<% String id = (String) session.getAttribute("id"); %>
<h2>Welcome, <%= id %>!</h2>
</body>
</html>
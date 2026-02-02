<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Page Control</title>
    <link rel="stylesheet" href="../css/page_control.css">
</head>
<body>
    <h2>Forward_action</h2>
    <hr>
    <form action="forward_action.jsp" method="post">
        forward_action: <input type="text" name="username">
        <input type="submit" value="Request">
    </form>
    <p>
        <hr>
    </p>
    <form action="response_sendRedirect.jsp" method="post">
        forward_action: <input type="text" name="username">
        <input type="submit" value="Response">
    </form>
</body>
</html>
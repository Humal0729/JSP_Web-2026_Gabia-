<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Session</title>
</head>
<body>
    <% 
    request.setCharacterEncoding("UTF-8");
    String id = request.getParameter("id");
    String pass = request.getParameter("pass");

    session.setAttribute("id", id);
    session.setAttribute("pass", pass);

    session.setMaxInactiveInterval(5); //세션유지시간 5초
    %>

    <h2>Welcome, <%= id %>!</h2>
    <a href="SessionShopping.jsp">SolShop</a>
    세션유지시간: <%= session.getMaxInactiveInterval() %>
<!--    세션유지시간: <%= session.setMaxInactiveInterval(-1) %> 무제한(브라우저 종료 시까지) -->
<!--    세션유지시간: <%= session.setMaxInactiveInterval(604800) %> 1주 -->
</body>
</html>
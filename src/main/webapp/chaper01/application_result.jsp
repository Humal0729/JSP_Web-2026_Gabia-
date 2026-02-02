<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang='kr'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>Document</title>
</head>
<body>
    <h2>Application Scope Result Page</h2>
    username에 설정된 값:
    <%= application.getAttribute("username") %> <br>
    <%
    Integer count = (Integer) application.getAttribute("count");
    int cnt = count.intValue()+1;
    application.setAttribute("count", cnt);
    %>
    
</body>
</html>
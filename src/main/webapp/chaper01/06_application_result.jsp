<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang='kr'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>Document</title>
</head>
<body>
    <h2>Application 영역</h2>
    1.서버정보:
    <%= application.getAttribute("serverinfo") %> <br> 2.서블릿 API 버전:
    <%= application.getAttribute("servletversion") %> <br> 3.06_application.jsp 실제 경로:
    <%= application.getAttribute("realpath") %> <br>

    <%
    application.setAttribute("username", "홍길동");
    application.log("username 속성에 홍길동 값 설정함");
    application.setAttribute("count", new Integer(0));
%>
</body>
</html>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html lang='kr'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>Tweet</title>
</head>
<body>
    <%
    request.setCharacterEncoding("UTF-8");

    String id = (String) session.getAttribute("id");
    String msg = request.getParameter("msg");
    
    // msg ArrayList의 msgs에서 예전 메시지 부르기
    ArrayList<String> msgs = (ArrayList<String>) application.getAttribute("msgs");

    //msgs가 null이면 새로 생성 후 application영역에 저장
    if(msgs == null) {
        msgs = new ArrayList<String>();
        application.setAttribute("msgs", msgs);
    }

    //신규 메시지 추가
    msgs.add(id+": "+msg); 

    //tweet_list로 이동
    response.sendRedirect("twitter_list.jsp");
    %>

</body>
</html>
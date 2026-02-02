<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
<%
// 오라클에 저장된 데이터로 가설
String dbid = "soldesk";
String dbpw = "12345";
// 폼에서 전송된 데이터 받기 (request 객체 사용)
request.setCharacterEncoding("UTF-8");
String id = request.getParameter("id");
String pass = request.getParameter("pass");

if(dbid.equals(id) && dbpw.equals(pass)) {
    // 로그인 성공
    session.setAttribute("id", id);
    session.setAttribute("pass", pass); // session 영역에 저장
    response.sendRedirect("ResponseLogin.jsp");
} else {
%>
<script>
    alert("로그인 실패! 아이디 또는 패스워드를 확인하세요.");
    history.back();
</script>
<%
    // 로그인 실패
}
%>
</body>
</html>
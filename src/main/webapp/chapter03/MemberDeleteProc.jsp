<%@page import="model.MemberDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>회원탈퇴</title>
<link rel="stylesheet" href="../css/member.css" />
</head>
<body>
<%
request.setCharacterEncoding("UTF-8");
%>
<jsp:useBean class="model.MemberDTO" id="mdto">
	<jsp:setProperty name="mdto" property="*" />
</jsp:useBean>

<%
String id = request.getParameter("id");
MemberDAO mdao = new MemberDAO();
//데이터베이스에 있는 비밀번호
String pass = mdao.getPass(mdto.getId());
if(pass.equals(mdto.getPass1())){
	mdao.deleteMember(id);
	response.sendRedirect("MemberList.jsp");
} else{
	%>
	<script type="text/javascript">
		alert("패스워드 불일치");
		history.go(-1);
	</script>
<%
}
%>
</body>
</html>
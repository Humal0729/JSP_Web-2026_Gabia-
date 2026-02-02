<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>주소록 등록</title>
<link rel="stylesheet" href="../css/addrlist.css" />
</head>
<body>
	<% request.setCharacterEncoding("utf-8"); %>
	
	<!-- AddrDTO의 addr, 프론트에서 작성한 데이터를 DTO를 통해 오라클에 저장  -->
	<jsp:useBean class="model.AddrDTO" id="addr">
		<jsp:setProperty name="addr" property="*" />
	</jsp:useBean>
	
	<!-- AddrDTO의 am, 백엔드의 AddrADO 객체를 활용해 데이터 등록, 출력, 검색  -->
	<jsp:useBean class="model.AddrDAO" id="am" scope="application"/>
	
	<%am.add(addr); %>
	
	<div class="container">
	<h2>등록완료</h2>
	
	<p>이름: <jsp:getProperty property="username" name="addr"/></p>
	<p>전화번호: <jsp:getProperty property="tel" name="addr"/></p>
	<p>이메일: <jsp:getProperty property="email" name="addr"/></p>
	<p>성별: <jsp:getProperty property="gender" name="addr"/></p>
	
	<hr>
	
	<a href="addr_list.jsp">주소 목록 보기</a>
	</div>
</body>
</html>
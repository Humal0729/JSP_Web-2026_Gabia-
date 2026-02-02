<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>JSTL</title>
</head>
<body bgcolor="ffffcc">
	<h3>&lt;c:remove&gt;</h3>
	
	<!-- java code: var msg = "free"; -->
	<c:set var="msg" value="free"/>
	before msg: ${msg }
	<br>
	
	<c:remove var="msg"/>
	after msg: ${msg }
	<hr>
	
	
	<h3>&lt;c:catch&gt;</h3>
	
	<c:catch var="errMsg">
		<%=9 / 0%>
	</c:catch>
	ERROR Message: ${errMsg}
	<p></p>
	<hr />
	
	
	<h3>&lt;c:if&gt;</h3>
	
	<c:set var="ifmsg" value="user1"/>
	ifmsg: ${ifmsg }
	<br>
	
	<c:if test="${ifmsg == 'user1' }" var="result">
	result: ${result }
	</c:if>
	<p></p>
	<br>
	
	<c:set var="name" value="김경민"/>
	이름: ${name }
	<br>
	
	<c:if test="${name eq '김경민' }">
		<p>김경민</p>>
	</c:if>
	<hr>
	
	<h3>&lt;c:choose&gt;</h3>
	<c:set var="age" value="24"/>
	<c:choose>
		<c:when test="${age>20 }">
			<p>성인</p>
		</c:when>
		<c:otherwise>
			<p>미성년자</p>
		</c:otherwise>
	</c:choose>
	<br>
	
	<c:set var="role" value="admin" />
	<c:choose>
		<c:when test="${role=='admin' }">
			<p>Welcome, Admin! You have full access</p>
		</c:when>
		<c:when test="${role=='user' }">
			<p>Welcome, User! You have limited access</p>
		</c:when>
		<c:otherwise>
			<p>Unknown role, access denied</p>
		</c:otherwise>
	</c:choose>
	<hr />
	
	<!-- c:forEach 태그  / 자바: for(int i=1;i<=5; i++)-->
	<c:forEach var="i" begin="1" end="5">
		<p>번호: ${i }</p>
	</c:forEach>
	
	
</body>
</html>
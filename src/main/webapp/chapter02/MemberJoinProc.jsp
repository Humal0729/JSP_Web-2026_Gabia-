<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "model.MemDTO" %>
<!DOCTYPE html>
<html lang='kr'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>Document</title>
    <link rel="stylesheet" href="../css/join.css">
</head>
<body>
    <center>
        <h2>Member Info</h2>
		<%
		request.setCharacterEncoding("utf-8");
		%>

        <!-- * MemberDTO mdto = new MemberDTO(); -->
        <jsp:useBean class="model.MemDTO" id="mdto">
            <jsp:setProperty name="mdto" property="*" />
        </jsp:useBean>

        <h2>ID: <jsp:getProperty name="mdto" property="id" /></h2>
        <h2>Email: <jsp:getProperty name="mdto" property="email"/></h2>
		<h2>Phone:<jsp:getProperty name="mdto" property="tel"/></h2>
		<h2>Address:<%-- <jsp:getProperty name="mdto" property="address"/> --%><%=mdto.getAddress() %></h2>
    </center>
</body>
</html>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="java.util.ArrayList"%>
<!DOCTYPE html>
<html lang='kr'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>장바구니 확인</title>
    <link rel="stylesheet" href="../css/formcss.css">
</head>
<body>
    <div align="center">
        <h2>장바구니</h2>
        <%
        //세션영역에서 상품 리스트 가져오기
        ArrayList<String> list = (ArrayList<String>) session.getAttribute("list");
        
        	if(list !=null && !list.isEmpty()){
            %>
            <ul>
            <%
            	for(String product:list){ %>
            	<li><%= product %></li>	
            	<% }%>
            </ul>
                  <p>총 상품 수: <%= list.size() %></p>
             <% } else { %>
                <p>장바구니가 비어 있습니다.</p>
            <% } %>
            <hr />
            <a href="selectProduct.jsp">상품 추가</a>
</div>
</body>
</html>
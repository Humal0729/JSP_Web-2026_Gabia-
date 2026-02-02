<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang='kr'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>Document</title>
    <link rel="stylesheet" href="../css/formcss.css">
</head>
<body>
    <% 
    request.setCharacterEncoding("UTF-8"); 
    // 사용자 이름을 세션에 저장
    String username = request.getParameter("username");

    if(username == null) {
        // request에서 username을 가져올 수 없으면 세션에서 가져오기
        username = (String) session.getAttribute("username");
    }

    session.setAttribute("username", username);
    %>

    <div align="center">
		<h2>상품 선택</h2>
		<p>
            <strong><%= session.getAttribute("username") %></strong>님, 환영합니다.
        </p>
        <form action="addProduct.jsp" method="get">
            <label>원하는 상품을 선택하십시오.</label>
            <select name="product">
                <option value="사과">사과</option>
                <option value="귤">귤</option>
				<option value="파인애플">파인애플</option>
				<option value="복숭아">복숭아</option>
				<option value="자몽">자몽</option>
			</select>
            <p></p>
			<input type="submit" value="추가" />
		</form>
		<hr />
		<a href="viewCart.jsp">장바구니 확인</a>
            </select>
        </form>
</body>
</html>
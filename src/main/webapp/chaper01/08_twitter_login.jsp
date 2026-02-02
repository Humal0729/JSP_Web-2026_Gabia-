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
    <div align="center">
		<h2>로그인</h2>
		<form method="POST" action="twitter_list.jsp">
			<label>사용자 아이디:</label> 
			<input type="text" name="id" placeholder="아이디를 입력하세요" required /> <br> <br> 
			<input type="submit" value="로그인" />
		</form>
	</div>
</body>
</html>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang='kr'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>Document</title>
    <link rel="stylesheet" href="css/join.css">
</head>
<body>
    <center>
<h2>로그인</h2>
<form action="LoginProc.jsp" method="post">
			<table align="center" width="300" border="1">
				<tr height="40">
					<td width="120" align="center">아이디</td>
					<td width="180" align="center">
					<input type="text" name="userid" size="10" placeholder="id">
					</td>
				</tr>
				<tr height="40">
					<td width="120" align="center">패스워드</td>
					<td width="180" align="center">
					<input type="password" name="password" size="10" placeholder="password"></td>
				</tr>
				<tr>
					<td align="center" colspan="2">
					<input type="submit" value="로그인"></td>
				</tr>
			</table>
		</form>
</center>
</body>
</html>
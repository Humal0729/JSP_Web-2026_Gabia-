<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>page_control_end</title>
    <style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
}

h2 {
    text-align: center;
    font-size: 2rem;
}
</style>
</head>
<body>
    <%
	request.setCharacterEncoding("utf-8");
	%>
<div>
    <h2>forward action 및 sendredirect 결과</h2>
		<hr />
		지금 보여지는 화면은 page_control_end.jsp에서 출력되는 결과!!
		<hr />
		이름: <%= request.getParameter("username") %>
        <br />
        전화번호: <%= request.getParameter("phone") %>
</div>
</body>
</html>
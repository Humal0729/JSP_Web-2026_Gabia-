<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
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
    String id = request.getParameter("id");

    if(id == null) {
        // request에서 id를 가져올 수 없으면 세션에서 가져오기
        id = (String) session.getAttribute("id");
        if(id == null) {
            response.sendRedirect("08_twitter_login.jsp");
            return; //sendRedirect 후의 코드 실행 방지
        }
    }

    session.setAttribute("id", id);
    %>

    <div align="center">
        <h3>Simple Twitter</h3>
        <p>Welcome, <strong><%= id %></strong>님!</p>
        <form action="tweet.jsp" method="post">
            <label>트윗 입력:</label>
            <input type="text" name="msg" placeholder="메시지를 입력하세요" required />
            <button type="submit" value="Tweet">전송</button>
        </form>
        <hr>

        <!-- 트윗 목록 -->
         <h4>트윗 목록</h4>
         <ul>
			<%
			ArrayList<String> msgs = (ArrayList<String>) application.getAttribute("msgs");

			if (msgs != null && !msgs.isEmpty()) {
				int index = 0;
				for (String msg : msgs) {
			%>
			<li><%=msg%></li>
			<%
					index++;
				}
			} else {
			%>
			<p>트윗이 없습니다. 첫 번째 트윗을 남겨보세요!</p>
			<%
			}
			%>
		</ul>
    </div>
</body>
</html>
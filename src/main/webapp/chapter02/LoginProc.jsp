<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5dc;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            width: 400px;
        }
        h2 {
            margin-bottom: 20px;
        }
        hr {
            margin: 20px 0;
        }
        .message {
            font-size: 18px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <!-- class:LoginDAO id=login -->
     <jsp:useBean class="model.LoginDAO" id="login" scope="page">
        <jsp:setProperty name="login" property="*" />
    </jsp:useBean>

    <div class="container">
        <h2>로그인 결과</h2>
        <hr />
        <div class="message">
        <%
        if(login.checkUser()){
            out.println("<strong>로그인 성공</strong>");
        }else{
            out.println("<strong>로그인 실패</strong>");
        }
        %>   
        </div>
        <hr />
        고객의 아이디: <jsp:getProperty name="login" property="userid" /><br/>
        고객의 패스워드: <jsp:getProperty name="login" property="userpw" />
    </div>
</body>
</html>
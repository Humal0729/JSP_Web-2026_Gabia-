<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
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
<jsp:forward page="page_control_end.jsp">
    <jsp:param name="phone" value="010-1234-5678" />
</jsp:forward>

</body>
</html>
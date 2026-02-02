<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <% String id = (String) session.getAttribute("id"); %>
    <h2>Welcome to SolShop, <%= id %>!</h2>

</body>
</html>
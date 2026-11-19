<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>输入姓名</title>
</head>
<body>
    <form action="people.jsp" method="post">
        <label for="name">姓名：</label>
        <input id="name" name="name" type="text" maxlength="10" required>
        <button type="submit">提交</button>
    </form>
</body>
</html>

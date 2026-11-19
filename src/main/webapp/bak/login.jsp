<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>用户登录</title>
</head>
<body>

<h2>用户登录</h2>

<form action="show.jsp" method="post">
    用户名：<input type="text" name="username"
                 value="<%= request.getParameter("username") == null ? "" : request.getParameter("username") %>"><br>
    密码：<input type="password" name="password"
                value="<%= request.getParameter("password") == null ? "" : request.getParameter("password") %>"><br>
    <input type="submit" value="登 录">
</form>

</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>登录成功</title>
</head>
<body>

<h2>登录成功</h2>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
%>

<table border="1" cellspacing="0" cellpadding="5">
    <tr>
        <td>用户名</td>
        <td><%= username %></td>
    </tr>
    <tr>
        <td>密码</td>
        <td><%= password %></td>
    </tr>
    <tr>
        <td>客户端使用的协议</td>
        <td><%= request.getProtocol() %></td>
    </tr>
    <tr>
        <td>用户请求的页面所在的位置</td>
        <td><%= request.getRequestURI() %></td>
    </tr>
    <tr>
        <td>客户提交信息的方式</td>
        <td><%= request.getMethod() %></td>
    </tr>
    <tr>
        <td>客户端的IP地址</td>
        <td><%= request.getRemoteAddr() %></td>
    </tr>
</table>

</body>
</html>
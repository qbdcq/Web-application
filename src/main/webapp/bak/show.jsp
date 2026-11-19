<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");

    String username = request.getParameter("username");
    String password = request.getParameter("password");

    if (!"admin".equals(username) || !"111".equals(password)) {
        response.sendRedirect("login.jsp");
        return;
    }

    session.setAttribute("username", username);

    // 网站计数：存放在 application 作用域，所有用户共享
    int visitCount;
    synchronized (application) {
        Integer count = (Integer) application.getAttribute("count");
        visitCount = (count == null ? 0 : count) + 1;
        application.setAttribute("count", visitCount);
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>主页面</title>
</head>
<body>

<h2>主页面</h2>

<p>欢迎你，<%= session.getAttribute("username") %></p>

<p>本站访问量：<%= visitCount %></p>

</body>
</html>
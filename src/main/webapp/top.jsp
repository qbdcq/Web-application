<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>顶部栏</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 30px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .header { text-align: left; color: white; text-shadow: 2px 2px 4px rgba(0,0,0,0.2); }
        h1 { font-size: 28px; letter-spacing: 2px; font-weight: 600; }
        .sub { font-size: 14px; opacity: 0.9; margin-top: 5px; }
        .user { color: white; font-size: 15px; }
        .user a { color: #fff; text-decoration: underline; margin-left: 10px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>🌡️ 智能环境监测系统</h1>
        <div class="sub">IoT Environmental Monitoring System</div>
    </div>
    <%
        com.iot.entity.User u = (com.iot.entity.User) session.getAttribute("loginUser");
        if (u != null) {
    %>
        <div class="user">👤 <%= u.getNickname() != null ? u.getNickname() : u.getUsername() %>
            <a href="logout.jsp" target="_top">退出</a>
        </div>
    <% } %>
</body>
</html>

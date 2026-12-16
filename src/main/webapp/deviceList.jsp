<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.iot.entity.Device" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>设备管理</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f7fc; padding: 30px 20px; margin: 0; }
        .container { max-width: 1100px; margin: 0 auto; background: white; border-radius: 24px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); padding: 20px 25px; }
        h2 { color: #2c3e50; border-left: 5px solid #667eea; padding-left: 20px; margin-top: 0; }
        table { width: 100%; border-collapse: collapse; border-radius: 16px; overflow: hidden; }
        th { background: #667eea; color: white; padding: 12px; }
        td { padding: 10px; text-align: center; border-bottom: 1px solid #e2e8f0; }
        .edit-link { background: #f6ad55; color: #2d3748; padding: 5px 16px; border-radius: 30px; text-decoration: none; font-weight: 500; }
        .del-link { background: #fc8181; color: white; padding: 5px 14px; border-radius: 30px; text-decoration: none; font-size: 13px; margin-left: 5px; }
        .online { color: #38a169; font-weight: 600; }
        .offline { color: #e53e3e; font-weight: 600; }
    </style>
</head>
<body>
<div class="container">
    <h2>📡 设备管理</h2>
    <% if (request.getAttribute("error") != null) { %>
        <div style="color:#c53030;text-align:center;background:#fff5f5;padding:12px;border-radius:12px;margin-bottom:15px;">数据库错误：<%= request.getAttribute("error") %></div>
    <% } %>
    <table>
        <tr><th>记录条数</th><th>设备名称</th><th>安装位置</th><th>类型</th><th>状态</th><th>操作</th></tr>
    <%
        int count = 0;
        List<Device> devices = (List<Device>) request.getAttribute("devices");
        if (devices == null) devices = new java.util.ArrayList<Device>();
        for (Device d : devices) { count++;
    %>
        <tr>
            <td><%= count %></td>
            <td><%= d.getName() %></td>
            <td><%= d.getLocation() %></td>
            <td><%= d.getType() %></td>
            <td><span class="<%= d.getStatus() == 1 ? "online" : "offline" %>"><%= d.getStatus() == 1 ? "在线" : "离线" %></span></td>
            <td>
                <a href="device?action=editForm&id=<%= d.getId() %>" class="edit-link">修改</a>
                <a href="device?action=delete&id=<%= d.getId() %>" class="del-link" onclick="return confirm('确认删除该设备吗？')">删除</a>
            </td>
        </tr>
    <% } %>
    </table>
    <div style="margin-top:20px;color:#4a5568;">📌 共 <strong><%= count %></strong> 台设备</div>
</div>
</body>
</html>

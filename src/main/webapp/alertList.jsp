<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.iot.entity.Alert" %>
<%@ page import="com.iot.dao.DeviceDao" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>告警处理</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f7fc; padding: 30px 20px; margin: 0; }
        .container { max-width: 1100px; margin: 0 auto; background: white; border-radius: 24px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); padding: 20px 25px; }
        h2 { color: #2c3e50; border-left: 5px solid #e53e3e; padding-left: 20px; margin-top: 0; }
        table { width: 100%; border-collapse: collapse; border-radius: 16px; overflow: hidden; }
        th { background: #e53e3e; color: white; padding: 12px; }
        td { padding: 10px; text-align: center; border-bottom: 1px solid #e2e8f0; }
        .unhandled { color: #e53e3e; font-weight: 600; }
        .handled { color: #a0aec0; }
        .handle-link { background: #38a169; color: white; padding: 5px 14px; border-radius: 30px; text-decoration: none; font-size: 13px; }
    </style>
</head>
<body>
<div class="container">
    <h2>⚠️ 告警处理</h2>
    <%
        List<Alert> alerts = (List<Alert>) request.getAttribute("alerts");
        if (alerts == null) alerts = new java.util.ArrayList<Alert>();
        DeviceDao deviceDao = new DeviceDao();
    %>
    <table>
        <tr><th>记录条数</th><th>设备</th><th>级别</th><th>告警内容</th><th>时间</th><th>状态</th><th>操作</th></tr>
    <%
        int count = 0;
        for (Alert a : alerts) { count++;
            String dName = "未知";
            try { dName = deviceDao.findById(a.getDeviceId()).getName(); } catch (Exception ignore) {}
    %>
        <tr>
            <td><%= count %></td>
            <td><%= dName %></td>
            <td><%= a.getLevel() %></td>
            <td style="text-align:left;"><%= a.getMessage() %></td>
            <td><%= a.getTs() %></td>
            <td class="<%= a.getHandled() == 0 ? "unhandled" : "handled" %>"><%= a.getHandled() == 0 ? "未处理" : "已处理" %></td>
            <td>
                <% if (a.getHandled() == 0) { %>
                    <a href="alert?action=handle&id=<%= a.getId() %>" class="handle-link">标记已处理</a>
                <% } else { %>
                    —
                <% } %>
            </td>
        </tr>
    <% } %>
    </table>
    <div style="margin-top:20px;color:#4a5568;">📌 共 <strong><%= count %></strong> 条告警记录</div>
</div>
</body>
</html>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.iot.entity.Device" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>修改设备</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #eef2f7; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; padding: 20px; }
        .card { background: white; max-width: 500px; width: 100%; padding: 30px 35px; border-radius: 28px; box-shadow: 0 20px 35px rgba(0,0,0,0.1); }
        h3 { text-align: center; color: #2c3e50; margin-bottom: 25px; font-size: 26px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 500; color: #4a5568; }
        input { width: 100%; padding: 12px 16px; border: 2px solid #e2e8f0; border-radius: 16px; font-size: 15px; outline: none; }
        input:focus { border-color: #ed8936; box-shadow: 0 0 0 3px rgba(237,137,54,0.2); }
        .btn-group { display: flex; gap: 15px; justify-content: center; margin-top: 30px; }
        button { background: #ed8936; color: white; border: none; padding: 12px 24px; border-radius: 40px; font-size: 16px; font-weight: 600; cursor: pointer; width: 120px; }
        button:hover { background: #dd6b20; }
        .cancel-btn { background: #cbd5e0; color: #2d3748; }
    </style>
</head>
<body>
<div class="card">
    <%
        Device d = (Device) request.getAttribute("device");
        if (d == null) {
    %>
        <h3 style="color:#e53e3e;">未找到设备</h3>
        <p style="text-align:center;"><a href="device?action=list" class="btn" style="color:white;text-decoration:none;">返回列表</a></p>
    <% } else { %>
    <h3>✏️ 修改设备</h3>
    <form action="device" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= d.getId() %>">
        <div class="form-group">
            <label>设备名称</label>
            <input type="text" name="name" value="<%= d.getName() %>" required>
        </div>
        <div class="form-group">
            <label>安装位置</label>
            <input type="text" name="location" value="<%= d.getLocation() %>" required>
        </div>
        <div class="form-group">
            <label>设备类型</label>
            <input type="text" name="type" value="<%= d.getType() %>">
        </div>
        <div class="form-group">
            <label>状态</label>
            <select name="status" style="width:100%;padding:12px 16px;border:2px solid #e2e8f0;border-radius:16px;font-size:15px;">
                <option value="1" <%= d.getStatus() == 1 ? "selected" : "" %>>在线</option>
                <option value="0" <%= d.getStatus() == 0 ? "selected" : "" %>>离线</option>
            </select>
        </div>
        <div class="btn-group">
            <button type="submit">保存</button>
            <button type="button" class="cancel-btn" onclick="location.href='device?action=list'">取消</button>
        </div>
    </form>
    <% } %>
</div>
</body>
</html>

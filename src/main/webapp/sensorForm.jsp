<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.iot.entity.Device" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>数据采集</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #eef2f7; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; padding: 20px; }
        .card { background: white; max-width: 500px; width: 100%; padding: 30px 35px; border-radius: 28px; box-shadow: 0 20px 35px rgba(0,0,0,0.1); }
        h3 { text-align: center; color: #2c3e50; margin-bottom: 25px; font-size: 26px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 500; color: #4a5568; }
        input, select { width: 100%; padding: 12px 16px; border: 2px solid #e2e8f0; border-radius: 16px; font-size: 15px; outline: none; }
        input:focus, select:focus { border-color: #667eea; }
        button { width: 100%; background: #667eea; color: white; border: none; padding: 12px; border-radius: 40px; font-size: 16px; font-weight: 600; cursor: pointer; margin-top: 10px; }
        button:hover { background: #5a67d8; }
        .error { background: #fff5f5; color: #c53030; padding: 10px; border-radius: 12px; margin-bottom: 15px; text-align: center; }
    </style>
</head>
<body>
<div class="card">
    <h3>📊 数据采集</h3>
    <% if (request.getAttribute("error") != null) { %>
        <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>
    <form action="sensor" method="post">
        <div class="form-group">
            <label>选择设备</label>
            <select name="deviceId" required>
    <%
        List<Device> devices = (List<Device>) request.getAttribute("devices");
        if (devices != null) for (Device d : devices) {
    %>
                <option value="<%= d.getId() %>"><%= d.getName() %>（<%= d.getLocation() %>）</option>
    <% } %>
            </select>
        </div>
        <div class="form-group">
            <label>温度（°C）</label>
            <input type="number" step="0.1" name="temperature" placeholder="如：25.5" required>
        </div>
        <div class="form-group">
            <label>湿度（%）</label>
            <input type="number" step="0.1" name="humidity" placeholder="如：55.0" required>
        </div>
        <button type="submit">上报数据</button>
    </form>
</div>
</body>
</html>

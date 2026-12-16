<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.iot.entity.SensorData" %>
<%@ page import="com.iot.entity.Device" %>
<%@ page import="com.iot.dao.DeviceDao" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>数据查询</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f7fc; padding: 30px 20px; margin: 0; }
        .container { max-width: 1100px; margin: 0 auto; background: white; border-radius: 24px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); padding: 20px 25px; }
        h2 { color: #2c3e50; border-left: 5px solid #667eea; padding-left: 20px; margin-top: 0; }
        table { width: 100%; border-collapse: collapse; border-radius: 16px; overflow: hidden; }
        th { background: #667eea; color: white; padding: 12px; }
        td { padding: 10px; text-align: center; border-bottom: 1px solid #e2e8f0; }
        .temp-high { color: #e53e3e; font-weight: 600; }
    </style>
</head>
<body>
<div class="container">
    <h2>🔍 数据查询（最新 100 条）</h2>
    <%
        List<SensorData> dataList = (List<SensorData>) request.getAttribute("dataList");
        if (dataList == null) dataList = new java.util.ArrayList<SensorData>();
        DeviceDao deviceDao = new DeviceDao();
    %>
    <table>
        <tr><th>记录条数</th><th>设备ID</th><th>设备名称</th><th>时间</th><th>温度(°C)</th><th>湿度(%)</th></tr>
    <%
        int count = 0;
        for (SensorData d : dataList) { count++;
            String dName = "未知";
            try { dName = deviceDao.findById(d.getDeviceId()).getName(); } catch (Exception ignore) {}
    %>
        <tr>
            <td><%= count %></td>
            <td><%= d.getDeviceId() %></td>
            <td><%= dName %></td>
            <td><%= d.getTs() %></td>
            <td class="<%= d.getTemperature() > 35 ? "temp-high" : "" %>"><%= d.getTemperature() %></td>
            <td class="<%= d.getHumidity() > 80 ? "temp-high" : "" %>"><%= d.getHumidity() %></td>
        </tr>
    <% } %>
    </table>
    <div style="margin-top:20px;color:#4a5568;">📌 共 <strong><%= count %></strong> 条采集记录</div>
</div>
</body>
</html>

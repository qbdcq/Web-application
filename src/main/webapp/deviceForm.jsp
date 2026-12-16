<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>添加设备</title>
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #eef2f7; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; padding: 20px; }
        .card { background: white; max-width: 500px; width: 100%; padding: 30px 35px; border-radius: 28px; box-shadow: 0 20px 35px rgba(0,0,0,0.1); }
        h3 { text-align: center; color: #2c3e50; margin-bottom: 25px; font-size: 26px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 500; color: #4a5568; }
        input { width: 100%; padding: 12px 16px; border: 2px solid #e2e8f0; border-radius: 16px; font-size: 15px; outline: none; }
        input:focus { border-color: #667eea; box-shadow: 0 0 0 3px rgba(102,126,234,0.2); }
        .btn-group { display: flex; gap: 15px; justify-content: center; margin-top: 30px; }
        button { background: #667eea; color: white; border: none; padding: 12px 24px; border-radius: 40px; font-size: 16px; font-weight: 600; cursor: pointer; width: 120px; }
        button:hover { background: #5a67d8; }
        .reset-btn { background: #cbd5e0; color: #2d3748; }
    </style>
</head>
<body>
<div class="card">
    <h3>➕ 添加设备</h3>
    <form action="device" method="post">
        <input type="hidden" name="action" value="add">
        <div class="form-group">
            <label>设备名称</label>
            <input type="text" name="name" placeholder="如：机房B温湿度传感器" required>
        </div>
        <div class="form-group">
            <label>安装位置</label>
            <input type="text" name="location" placeholder="如：二号机房" required>
        </div>
        <div class="form-group">
            <label>设备类型</label>
            <input type="text" name="type" placeholder="温湿度传感器" value="温湿度传感器">
        </div>
        <div class="btn-group">
            <button type="submit">提交</button>
            <button type="reset" class="reset-btn">取消</button>
        </div>
    </form>
</div>
</body>
</html>

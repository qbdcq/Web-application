<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>导航菜单</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            background: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            border-right: 1px solid #e0e0e0;
            height: 100%;
        }
        .nav-container { padding: 30px 15px; }
        .nav-item { margin-bottom: 15px; }
        .nav-item a {
            display: block;
            padding: 12px 20px;
            background: white;
            text-decoration: none;
            color: #333;
            border-radius: 12px;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            border-left: 4px solid #667eea;
        }
        .nav-item a:hover {
            background: #667eea;
            color: white;
            transform: translateX(5px);
            box-shadow: 0 4px 12px rgba(102,126,234,0.3);
            border-left-color: #fff;
        }
        .icon { margin-right: 10px; font-size: 18px; }
    </style>
</head>
<body>
    <div class="nav-container">
        <div class="nav-item">
            <a href="device?action=list" target="main">
                <span class="icon">📡</span> 设备管理
            </a>
        </div>
        <div class="nav-item">
            <a href="device?action=addForm" target="main">
                <span class="icon">➕</span> 添加设备
            </a>
        </div>
        <div class="nav-item">
            <a href="sensor?action=addForm" target="main">
                <span class="icon">📊</span> 数据采集
            </a>
        </div>
        <div class="nav-item">
            <a href="sensor?action=list" target="main">
                <span class="icon">🔍</span> 数据查询
            </a>
        </div>
        <div class="nav-item">
            <a href="alert" target="main">
                <span class="icon">⚠️</span> 告警处理
            </a>
        </div>
    </div>
</body>
</html>

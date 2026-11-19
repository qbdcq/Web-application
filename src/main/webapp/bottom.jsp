<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>欢迎页</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                background: linear-gradient(120deg, #f0f2f5 0%, #e9ecef 100%);
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
            }
            .welcome-card {
                text-align: center;
                background: white;
                padding: 50px 40px;
                border-radius: 32px;
                box-shadow: 0 20px 35px rgba(0,0,0,0.1);
                max-width: 500px;
                width: 90%;
                transition: transform 0.3s;
            }
            .welcome-card:hover {
                transform: translateY(-5px);
            }
            h2 {
                color: #333;
                margin-bottom: 15px;
                font-size: 32px;
            }
            p {
                color: #666;
                line-height: 1.6;
                margin: 20px 0;
            }
            .date {
                font-size: 16px;
                color: #667eea;
                font-weight: 500;
                margin-top: 20px;
            }
        </style>
    </head>
    <body>
        <div class="welcome-card">
            <h2>🎓 欢迎使用学生管理系统</h2>
            <p>请从左侧菜单选择功能：查询、添加、删除或修改学生信息。</p>
            <div class="date">
                <%= new java.text.SimpleDateFormat("yyyy年MM月dd日 EEEE").format(new java.util.Date()) %>
            </div>
        </div>
    </body>
</html>
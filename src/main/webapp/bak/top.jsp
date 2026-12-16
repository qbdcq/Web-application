<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>顶部栏</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                height: 100%;
                display: flex;
                align-items: center;
                justify-content: center;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            .header {
                text-align: center;
                color: white;
                text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
            }
            h1 {
                font-size: 28px;
                letter-spacing: 2px;
                font-weight: 600;
            }
            .sub {
                font-size: 14px;
                opacity: 0.9;
                margin-top: 5px;
            }
        </style>
    </head>
    <body>
        <div class="header">
            <h1>📚 学生信息管理系统</h1>
            <div class="sub">Student Information Management System</div>
        </div>
    </body>
</html>
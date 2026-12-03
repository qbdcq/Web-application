<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>添加学生信息</title>
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #eef2f7;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        .card {
            background: white;
            max-width: 500px;
            width: 100%;
            padding: 30px 35px;
            border-radius: 28px;
            box-shadow: 0 20px 35px rgba(0,0,0,0.1);
            transition: 0.3s;
        }
        .card h3 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
            font-size: 26px;
            font-weight: 600;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #4a5568;
        }
        input {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e2e8f0;
            border-radius: 16px;
            font-size: 15px;
            transition: all 0.2s;
            outline: none;
            font-family: inherit;
        }
        input:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.2);
        }
        .btn-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }
        button, .btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 40px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
            width: 120px;
        }
        button:hover {
            background: #5a67d8;
            transform: translateY(-2px);
            box-shadow: 0 5px 12px rgba(102,126,234,0.4);
        }
        .reset-btn {
            background: #cbd5e0;
            color: #2d3748;
        }
        .reset-btn:hover {
            background: #a0aec0;
            transform: translateY(-2px);
            box-shadow: none;
        }
    </style>
</head>
<body>
    <div class="card">
        <h3>➕ 添加学生信息</h3>
        <% if (request.getAttribute("message") != null) { %>
            <div style="color:#e53e3e;text-align:center;background:#fff5f5;padding:10px;border-radius:12px;margin-bottom:15px;"><%=request.getAttribute("message") %></div>
        <% } %>
        <form action="student" method="post">
            <input type="hidden" name="action" value="add">
            <div class="form-group">
                <label>学号</label>
                <input type="text" name="id" placeholder="请输入学号" required>
            </div>
            <div class="form-group">
                <label>姓名</label>
                <input type="text" name="name" placeholder="请输入姓名" required>
            </div>
            <div class="form-group">
                <label>性别</label>
                <input type="text" name="sex" placeholder="男/女" required>
            </div>
            <div class="form-group">
                <label>年龄</label>
                <input type="text" name="age" placeholder="请输入年龄" required>
            </div>
            <div class="form-group">
                <label>成绩</label>
                <input type="text" name="grade" placeholder="请输入成绩" step="0.1" required>
            </div>
            <div class="btn-group">
                <button type="submit">提交</button>
                <button type="reset" class="reset-btn">取消</button>
            </div>
        </form>
    </div>
</body>
</html>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*"%>
<%@ page import="com.ncist.bean.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改学生信息</title>
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f7fc;
            padding: 30px 20px;
            margin: 0;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            border-radius: 24px;
            padding: 20px 25px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        h2 { color: #2c3e50; border-left: 5px solid #f6ad55; padding-left: 20px; }
        table { width: 100%; border-collapse: collapse; }
        td { padding: 10px; }
        label { font-weight: 500; color: #4a5568; }
        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 10px 14px;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            outline: none;
            box-sizing: border-box;
            font-size: 15px;
        }
        input[type="text"]:focus, input[type="number"]:focus {
            border-color: #ed8936;
        }
        .btn-group { text-align: center; margin-top: 20px; }
        .save-btn {
            background: #f6ad55;
            color: #2d3748;
            padding: 10px 32px;
            border-radius: 30px;
            border: none;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
        }
        .save-btn:hover { background: #ed8936; color: white; }
        .msg { color: #e53e3e; font-size: 18px; text-align: center; margin: 20px 0; }
    </style>
</head>
<body>
<div class="container">
    <h2>✏️ 修改学生信息</h2>
    <%
        String id = request.getParameter("id");
        Student stu = (Student) request.getAttribute("stu");
        String error = (String) request.getAttribute("error");
        String message = (String) request.getAttribute("message");
        if (stu == null) {
    %>
        <div class="msg"><%= error != null ? "数据库错误：" + error : "未找到学号为 " + id + " 的学生！" %></div>
        <p style="text-align:center;"><a href="student?action=updateForm" class="save-btn">返回列表</a></p>
    <%
        } else {
    %>
    <form action="student" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%=stu.getId()%>">
        <% if (message != null) { %>
        <div class="msg"><%=message %></div>
        <% } %>
        <table>
            <tr><td><label>学号</label></td><td><input type="text" value="<%=stu.getId()%>" readonly></td></tr>
            <tr><td><label>姓名</label></td><td><input type="text" name="name" value="<%=stu.getName()%>" required></td></tr>
            <tr><td><label>性别</label></td><td><input type="text" name="sex" value="<%=stu.getSex()%>" required></td></tr>
            <tr><td><label>年龄</label></td><td><input type="number" name="age" value="<%=stu.getAge()%>" required></td></tr>
            <tr><td><label>成绩</label></td><td><input type="number" step="0.1" name="grade" value="<%=stu.getGrade()%>" required></td></tr>
        </table>
        <div class="btn-group">
            <button type="submit" class="save-btn">保存修改</button>
        </div>
    </form>
    <%
        }
    %>
</div>
</body>
</html>
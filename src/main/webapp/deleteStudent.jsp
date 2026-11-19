<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*"%>
<%@ page import="java.util.List" %>
<%@ page import="com.ncist.bean.Student" %>
<%@ page import="com.ncist.dao.StudentDao" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>删除学生信息</title>
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f7fc;
            padding: 30px 20px;
            margin: 0;
        }
        .container {
            max-width: 1100px;
            margin: 0 auto;
            background: white;
            border-radius: 24px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            padding: 20px 25px 30px;
        }
        h2 { color: #2c3e50; border-left: 5px solid #e53e3e; padding-left: 20px; margin-top: 0; }
        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 16px;
            overflow: hidden;
        }
        th { background: #4a5568; color: white; padding: 12px; }
        td { padding: 10px; text-align: center; border-bottom: 1px solid #e2e8f0; }
        .delete-link {
            background: #fc8181;
            color: white;
            padding: 6px 14px;
            border-radius: 30px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
            transition: 0.2s;
            display: inline-block;
        }
        .delete-link:hover {
            background: #e53e3e;
            transform: scale(1.02);
        }
        .count-info {
            margin-top: 20px;
            background: #fff5f5;
            padding: 10px 18px;
            border-radius: 30px;
            display: inline-block;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>🗑️ 删除学生信息</h2>
    <table>
        <tr><th>记录条数</th><th>学号</th><th>姓名</th><th>性别</th><th>年龄</th><th>成绩</th><th>操作</th></tr>
    <%
        int count = 0;
        String error = null;
        List<Student> students = null;
        try {
            StudentDao dao = new StudentDao();
            students = dao.getAllStudents();
        } catch (SQLException e) {
            e.printStackTrace();
            error = e.getMessage();
        }
    %>
    <% if (error != null) { %>
        <tr>
            <td colspan="7" style="color:#e53e3e;text-align:center;">数据库错误：<%=error %></td>
        </tr>
    <% } else { %>
        <% for (Student stu : students) {
               count++;
        %>
        <tr>
            <td><%=count %></td>
            <td><%=stu.getId() %></td>
            <td><%=stu.getName() %></td>
            <td><%=stu.getSex() %></td>
            <td><%=stu.getAge() %></td>
            <td><%=stu.getGrade() %></td>
            <td><a href="doDeleteStudent.jsp?id=<%=stu.getId() %>" class="delete-link" onclick="return confirm('确认删除学号为 <%=stu.getId() %>的学生吗？')">删除</a></td>
        </tr>
        <% } %>
    <% } %>
    </table>
    <div class="count-info">📌 当前共 <strong><%=count %></strong> 条记录，点击删除将永久移除。</div>
</div>
</body>
</html>
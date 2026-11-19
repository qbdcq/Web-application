<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*"%>
<%@ page import="java.util.List" %>
<%@ page import="com.ncist.bean.Student" %>
<%@ page import="com.ncist.dao.StudentDao" %>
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
            max-width: 1100px;
            margin: 0 auto;
            background: white;
            border-radius: 24px;
            padding: 20px 25px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        h2 { color: #2c3e50; border-left: 5px solid #f6ad55; padding-left: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #ed8936; color: white; padding: 12px; }
        td { padding: 10px; text-align: center; border-bottom: 1px solid #e2e8f0; }
        .edit-link {
            background: #f6ad55;
            color: #2d3748;
            padding: 5px 16px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 500;
            transition: 0.2s;
        }
        .edit-link:hover { background: #ed8936; color: white; }
    </style>
</head>
<body>
<div class="container">
    <h2>✏️ 选择要修改的学生</h2>
    <table>
        <tr><th>学号</th><th>姓名</th><th>性别</th><th>年龄</th><th>成绩</th><th>操作</th></tr>
    <%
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
            <td colspan="6" style="color:#e53e3e;text-align:center;">数据库错误：<%=error %></td>
        </tr>
    <% } else { %>
        <% for (Student stu : students) { %>
        <tr>
            <td><%=stu.getId()%></td>
            <td><%=stu.getName()%></td>
            <td><%=stu.getSex()%></td>
            <td><%=stu.getAge()%></td>
            <td><%=stu.getGrade()%></td>
            <td><a href="updateStudentCheck.jsp?id=<%=stu.getId()%>" class="edit-link">修改</a></td>
        </tr>
        <% } %>
    <% } %>
    </table>
</div>
</body>
</html>
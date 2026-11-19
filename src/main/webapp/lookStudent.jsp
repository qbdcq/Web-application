<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*"%>
<%@ page import="java.util.List" %>
<%@ page import="com.ncist.bean.Student" %>
<%@ page import="com.ncist.dao.StudentDao" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>学生信息查询</title>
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
            overflow: hidden;
            padding: 20px 25px 30px 25px;
        }
        h2 {
            text-align: center;
            color: #2c3e50;
            margin-top: 0;
            margin-bottom: 25px;
            font-weight: 600;
            border-left: 5px solid #667eea;
            padding-left: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 1px 3px rgba(0,0,0,0.05);
        }
        th {
            background: #667eea;
            color: white;
            padding: 14px 12px;
            font-weight: 600;
            font-size: 15px;
        }
        td {
            padding: 12px 10px;
            text-align: center;
            border-bottom: 1px solid #e2e8f0;
            color: #2d3748;
        }
        tr:hover {
            background-color: #f1f5f9;
            transition: 0.2s;
        }
        .clearfix {
            display: flex;
            justify-content: flex-end;
            margin-top: 25px;
        }
        .count-info {
            text-align: right;
            font-size: 16px;
            color: #4a5568;
            background: #eef2ff;
            padding: 12px 20px;
            border-radius: 40px;
        }
        @media (max-width: 768px) {
            table, thead, tbody, th, td, tr { display: block; }
            th { display: none; }
            td { position: relative; padding-left: 50%; text-align: left; }
            td:before { content: attr(data-label); position: absolute; left: 10px; width: 45%; font-weight: bold; color: #667eea; }
        }
    </style>
</head>
<body>
<div class="container">
    <h2>📋 学生信息列表</h2>
        <table>
        <thead>
            <tr><th>记录条数</th><th>学号</th><th>姓名</th><th>性别</th><th>年龄</th><th>成绩</th></tr>
        </thead>
        <tbody>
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
                <td colspan="6" style="color:#e53e3e;text-align:center;font-size:18px;">数据库错误：<%=error %></td>
            </tr>
    <% } else { %>
        <% for (Student stu : students) {
               count++;
        %>
            <tr>
                <td data-label="记录条数"><%=count %></td>
                <td data-label="学号"><%=stu.getId() %></td>
                <td data-label="姓名"><%=stu.getName() %></td>
                <td data-label="性别"><%=stu.getSex() %></td>
                <td data-label="年龄"><%=stu.getAge() %></td>
                <td data-label="成绩"><%=stu.getGrade() %></td>
            </tr>
        <% } %>
    <% } %>
        </tbody>
    </table>
    <div class="clearfix">
        <div class="count-info">📊 共 <strong><%=count %></strong> 名学生</div>
    </div>
</div>
</body>
</html>
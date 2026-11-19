<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*"%>
<%@ page import="com.ncist.bean.Student" %>
<%@ page import="com.ncist.dao.StudentDao" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>添加处理</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #eef2f7;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .result-card {
            background: white;
            padding: 40px;
            border-radius: 28px;
            text-align: center;
            box-shadow: 0 20px 30px rgba(0,0,0,0.1);
            width: 350px;
        }
        .success { color: #38a169; font-size: 24px; margin-bottom: 15px; }
        .fail { color: #e53e3e; font-size: 24px; margin-bottom: 15px; }
        .btn {
            display: inline-block;
            margin-top: 25px;
            background: #667eea;
            color: white;
            text-decoration: none;
            padding: 10px 28px;
            border-radius: 40px;
            font-weight: 600;
            transition: 0.2s;
            border: none;
            cursor: pointer;
        }
        .btn:hover { background: #5a67d8; transform: translateY(-2px); }
    </style>
</head>
<body>
 <% 
 	request.setCharacterEncoding("utf-8");
 	String id=request.getParameter("id");
 	String name =request.getParameter("name");
 	String sex=request.getParameter("sex");
 	String strage =request.getParameter("age");
 	String strgrade=request.getParameter("grade");

 	boolean isSuccess= false;
 	String message="";
 	try {
	    Student stu = new Student();
	    stu.setId(id);
	    stu.setName(name);
	    stu.setSex(sex);
	    stu.setAge(Integer.parseInt(strage));
	    stu.setGrade(Float.parseFloat(strgrade));

	    StudentDao dao = new StudentDao();
        if (dao.addStudent(stu)) {
            isSuccess = true;
            message = "✅ 添加成功！";
        } else {
            message = "❌ 添加失败，请稍后重试";
        }
    } catch(Exception e) {
        message = "⚠️ 错误：" + e.getMessage();
    }
	%>

 
<div class="result-card">
    <div class="<%= isSuccess ? "success" : "fail" %>"><%= message %></div>
    <form action="addStudent.jsp" method="post">
        <button type="submit" class="btn">➕ 继续添加</button>
    </form>
    <form action="lookStudent.jsp" method="post" style="margin-top: 10px;">
        <button type="submit" class="btn" style="background:#48bb78;">📋 查看列表</button>
    </form>
</div>
</body>
</html>
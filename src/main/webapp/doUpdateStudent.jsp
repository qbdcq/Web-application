<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page language="java" import="java.sql.*"%>
<%@ page import="com.ncist.bean.Student" %>
<%@ page import="com.ncist.dao.StudentDao" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>修改处理</title>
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
        .card {
            background: white;
            padding: 40px;
            border-radius: 28px;
            text-align: center;
            width: 350px;
            box-shadow: 0 20px 30px rgba(0,0,0,0.1);
        }
        .msg { font-size: 22px; margin-bottom: 20px; }
        .btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 10px 28px;
            border-radius: 40px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
            margin: 5px;
        }
        .btn:hover { background: #5a67d8; }
    </style>
</head>
<body>
  <% 
 	request.setCharacterEncoding("utf-8");
  	String id=request.getParameter("id");
  	String name=request.getParameter("name");
  	String sex=request.getParameter("sex");
  	String strage=request.getParameter("age");
  	String strgrade=request.getParameter("grade");
  	boolean ok= false;
  	try {
	    Student stu = new Student();
	    stu.setId(id);
	    stu.setName(name);
	    stu.setSex(sex);
	    stu.setAge(Integer.parseInt(strage));
	    stu.setGrade(Float.parseFloat(strgrade));

	    StudentDao dao = new StudentDao();
  	    ok = dao.updateStudent(stu);
    } catch (Exception e) {
        e.printStackTrace();
    }
	%>
    
<div class="card">
    <div class="msg"><%=ok ? "✅ 修改成功！" : "❌ 修改失败，请检查学号是否存在" %></div>
    <form action="updateStudent.jsp" method="post">
        <button type="submit" class="btn">🔙 返回列表</button>
    </form>
    <form action="lookStudent.jsp" method="post">
        <button type="submit" class="btn" style="background:#48bb78;">📋 查看全部学生</button>
    </form>
</div>
</body>
</html>
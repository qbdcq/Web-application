<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!--1 导入JDBC API -->
<%@ page language="java" import="java.sql.*"%>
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
 		int age=Integer.parseInt(strage);
 		float grade= Float.parseFloat(strgrade);
 		
 		Connection conn = null;
		Statement stmt = null;
		String sDBDriver = "com.mysql.cj.jdbc.Driver";
		String sConnStr = "jdbc:mysql://localhost:3306/test";
		String username = "root";
		String password = "3313";
		int count = 0;
		boolean isSuccess= false;
		String message="";
		//2 装载驱动程序
		try {
			Class.forName(sDBDriver);
		} catch (ClassNotFoundException ex) {
			System.err.println(ex.getMessage());
		}
		try {
			//3 建立数据库连接
			conn = DriverManager.getConnection(sConnStr, username, password);
			//4 创建Statement对象
			stmt = conn.createStatement();
			//5 执行sql语句
			String sql = "insert into student values('"+id+"','"+name+"','"+sex+"',"+age+","+grade+")";
			System.out.println(sql);
			int result = stmt.executeUpdate(sql);
	        if(result == 1) {
	            isSuccess = true;
	            message = "✅ 添加成功！";
	        } else {
	            message = "❌ 添加失败，请稍后重试";
	        }
	    } catch(Exception e) {
	        message = "⚠️ 错误：" + e.getMessage();
	    } finally{
	    	try {
				if (stmt != null) stmt.close();
				if (conn != null) conn.close();
	        } catch (SQLException ex) {
	            ex.printStackTrace();
	        }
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
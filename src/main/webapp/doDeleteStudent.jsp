<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!--1 导入JDBC API -->
<%@ page language="java" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>删除处理</title>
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
        }
        .btn:hover { background: #5a67d8; }
    </style>
</head>
<body>
  <% 
	    request.setCharacterEncoding("utf-8");
  		String id=request.getParameter("id");
  		
  		Connection conn = null;
		ResultSet rs = null;
		Statement stmt = null;
	
		String sDBDriver = "com.mysql.cj.jdbc.Driver";
		String sConnStr = "jdbc:mysql://localhost:3306/test";
		String username = "root";
		String password = "3313";
		int count = 0;
		boolean ok= false;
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

			String sql = "delete from student where id='"+id+"'";
			int num=stmt.executeUpdate(sql);
			if( num==1)
				ok=true;
		}catch(SQLException e){
			e.printStackTrace();
		}finally{
			try {
				if (stmt != null) stmt.close();
				if (conn != null) conn.close();
			} catch (SQLException ex) {
				ex.printStackTrace();
			}
		}
	%>
    
<div class="card">
    <div class="msg"><%=ok ? "✅ 删除成功！" : "❌ 删除失败，请检查学号是否存在" %></div>
    <form action="deleteStudent.jsp" method="post">
        <button type="submit" class="btn">🔙 返回列表</button>
    </form>
</div>
</body>
</html>
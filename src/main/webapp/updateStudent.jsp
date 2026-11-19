<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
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
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;
            String sDBDriver = "com.mysql.jdbc.Driver";
            String sConnStr = "jdbc:mysql://localhost:3306/test?useUnicode=true&characterEncoding=utf-8";
            String username = "root";
            String password = "3313";
            try {
                Class.forName(sDBDriver);
                conn = DriverManager.getConnection(sConnStr, username, password);
                stmt = conn.createStatement();
                rs = stmt.executeQuery("select * from student");
                while(rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String sex = rs.getString("sex");
                    int age = rs.getInt("age");
                    double grade = rs.getDouble("grade");
        %>
        <tr>
            <td><%=id%></td><td><%=name%></td><td><%=sex%></td><td><%=age%></td><td><%=grade%></td>
            <td><a href="updateStudentCheck.jsp?id=<%=id%>" class="edit-link">修改</a></td>
        </tr>
        <%      }
            } catch(Exception e) { out.println("<div style='color:red'>错误："+e+"</div>");
            } finally { try { if(rs!=null) rs.close(); if(stmt!=null) stmt.close(); if(conn!=null) conn.close(); } catch(Exception e){} }
        %>
    </table>
</div>
</body>
</html>
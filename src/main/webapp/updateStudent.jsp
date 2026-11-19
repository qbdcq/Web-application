<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.ncist.entity.Student,com.ncist.service.StudentService,java.util.List" %>
<%
    List<Student> students = null;
    String error = null;
    try { students = new StudentService().findAll(); } catch (Exception e) { error = e.getMessage(); }
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>修改学生信息</title><style>*{box-sizing:border-box}body{font-family:Arial,sans-serif;background:#f4f7fc;padding:30px;margin:0}.container{max-width:1100px;margin:auto;background:white;border-radius:20px;padding:25px;box-shadow:0 10px 30px #0002}h2{color:#2c3e50}table{width:100%;border-collapse:collapse}th{background:#ed8936;color:white;padding:12px}td{padding:10px;text-align:center;border-bottom:1px solid #e2e8f0}.edit{background:#f6ad55;color:#2d3748;padding:7px 15px;border-radius:20px;text-decoration:none}</style></head>
<body><div class="container"><h2>选择要修改的学生</h2>
<% if(error!=null){ %><p style="color:#e53e3e">数据库错误：<%=error%></p><% } else { %>
<table><tr><th>学号</th><th>姓名</th><th>性别</th><th>年龄</th><th>成绩</th><th>操作</th></tr>
<% for(Student student:students){ %><tr><td><%=student.getId()%></td><td><%=student.getName()%></td><td><%=student.getSex()%></td><td><%=student.getAge()%></td><td><%=student.getGrade()%></td><td><a class="edit" href="updateStudentCheck.jsp?id=<%=java.net.URLEncoder.encode(student.getId(), "UTF-8")%>">修改</a></td></tr><%}%>
</table><%}%></div></body></html>

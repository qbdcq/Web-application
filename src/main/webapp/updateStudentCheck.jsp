<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.ncist.entity.Student,com.ncist.service.StudentService" %>
<%
    request.setCharacterEncoding("UTF-8");
    String error = null;
    Student student = null;
    try { student = new StudentService().findById(request.getParameter("id")); if (student == null) error = "未找到该学生"; }
    catch (Exception e) { error = e.getMessage(); }
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>编辑学生</title><style>*{box-sizing:border-box}body{font-family:Arial,sans-serif;background:#eef2f7;display:flex;justify-content:center;align-items:center;min-height:100vh;margin:0;padding:20px}.card{background:white;padding:30px 35px;border-radius:22px;width:100%;max-width:500px;box-shadow:0 12px 30px #0002}h2{text-align:center;color:#2c3e50}.group{margin:16px 0}label{display:block;margin-bottom:7px;color:#4a5568}input{width:100%;padding:11px 14px;border:1px solid #cbd5e0;border-radius:12px;font-size:15px}.btn{width:100%;margin-top:12px;padding:12px;background:#ed8936;color:white;border:0;border-radius:30px;font-size:16px;cursor:pointer}</style></head>
<body><div class="card"><h2>修改学生信息</h2>
<% if(error!=null){ %><p style="color:#e53e3e"><%=error%></p><a href="updateStudent.jsp">返回</a><% } else { %>
<form action="doUpdateStudent.jsp" method="post">
<div class="group"><label>学号</label><input name="id" value="<%=student.getId()%>" readonly></div>
<div class="group"><label>姓名</label><input name="name" value="<%=student.getName()%>" required></div>
<div class="group"><label>性别</label><input name="sex" value="<%=student.getSex()%>" required></div>
<div class="group"><label>年龄</label><input name="age" type="number" min="1" value="<%=student.getAge()%>" required></div>
<div class="group"><label>成绩</label><input name="grade" type="number" step="0.1" value="<%=student.getGrade()%>" required></div>
<button class="btn" type="submit">保存修改</button></form><%}%></div></body></html>

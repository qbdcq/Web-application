<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.ncist.entity.Student,com.ncist.service.StudentService" %>
<%
    request.setCharacterEncoding("UTF-8");
    boolean isSuccess = false;
    String message;
    try {
        Student student = new Student(request.getParameter("id"), request.getParameter("name"),
                request.getParameter("sex"), Integer.parseInt(request.getParameter("age")),
                Float.parseFloat(request.getParameter("grade")));
        isSuccess = new StudentService().add(student);
        message = isSuccess ? "添加成功" : "添加失败，请稍后重试";
    } catch (Exception e) {
        message = "操作失败：" + e.getMessage();
    }
%>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>添加处理</title>
<style>body{font-family:Arial,sans-serif;background:#eef2f7;display:flex;justify-content:center;align-items:center;height:100vh;margin:0}.card{background:#fff;padding:40px;border-radius:20px;text-align:center;box-shadow:0 12px 30px #0002;width:350px}.success{color:#38a169;font-size:24px}.fail{color:#e53e3e;font-size:20px}.btn{display:inline-block;margin:12px 5px 0;background:#667eea;color:white;text-decoration:none;padding:10px 22px;border-radius:30px}</style></head>
<body><div class="card"><div class="<%= isSuccess ? "success" : "fail" %>"><%= message %></div>
<a class="btn" href="addStudent.jsp">继续添加</a><a class="btn" href="lookStudent.jsp">查看列表</a></div></body></html>

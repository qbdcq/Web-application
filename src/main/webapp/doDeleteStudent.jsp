<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.ncist.service.StudentService" %>
<%
    request.setCharacterEncoding("UTF-8");
    boolean ok = false;
    String message;
    try { ok = new StudentService().delete(request.getParameter("id")); message = ok ? "删除成功" : "未找到该学生，删除失败"; }
    catch (Exception e) { message = "操作失败：" + e.getMessage(); }
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>删除处理</title><style>body{font-family:Arial,sans-serif;background:#eef2f7;display:flex;justify-content:center;align-items:center;height:100vh;margin:0}.card{background:white;padding:40px;border-radius:20px;text-align:center;width:350px;box-shadow:0 12px 30px #0002}.msg{font-size:22px;color:<%=ok?"#38a169":"#e53e3e"%>}.btn{display:inline-block;margin-top:20px;background:#667eea;color:white;text-decoration:none;padding:10px 24px;border-radius:30px}</style></head><body><div class="card"><div class="msg"><%=message%></div><a href="deleteStudent.jsp" class="btn">返回列表</a></div></body></html>

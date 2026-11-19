<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // 防止中文乱码
    request.setCharacterEncoding("UTF-8");

    String username = request.getParameter("username");
    String password = request.getParameter("password");
    username = (username == null) ? "" : username.trim();
    password = (password == null) ? "" : password.trim();

    if (username.isEmpty() && password.isEmpty()) {
        // 1) 用户名和密码都不输入：跳回登录页
        response.sendRedirect("login.jsp");
    } else if (username.isEmpty() || password.isEmpty()) {
        // 2) 只输入其中一项：转发回登录页，request 参数保留，已输入内容回显
        request.getRequestDispatcher("login.jsp").forward(request, response);
    } else {
        // 3) 完整输入：转发到成功页
        request.getRequestDispatcher("success.jsp").forward(request, response);
    }
%>
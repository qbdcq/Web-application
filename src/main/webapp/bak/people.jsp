<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%!
    StringBuffer person;
    int count = 0;

    public void judge() {
        if (count == 0) {
            person = new StringBuffer();
        }
    }

    public void addPerson(String p) {
        person.append(p);
        count++;
    }
%>
<%
    request.setCharacterEncoding("UTF-8");
    String name = request.getParameter("name");

    if (name == null || name.trim().isEmpty() || name.length() > 10) {
%>
        <jsp:forward page="inputName.jsp" />
<%
    }

    judge();
    addPerson(name);
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>人员信息</title>
</head>
<body>
    <p>person：<%= person %></p>
    <p>count：<%= count %></p>
</body>
</html>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>学生信息管理系统</title>
        <style>
            body {
                margin: 0;
                padding: 0;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }
            frameset {
                border: none;
            }
        </style>
    </head>
    <frameset rows="80,*" frameborder="0" framespacing="0">
        <frame src="top.jsp" scrolling="no" marginwidth="0" marginheight="0">
        <frameset cols="220,*" frameborder="0" framespacing="0">
            <frame src="left.jsp" scrolling="auto" marginwidth="0" marginheight="0">
            <frame src="bottom.jsp" name="main" scrolling="auto" marginwidth="0" marginheight="0">
        </frameset>
    </frameset>
</html>
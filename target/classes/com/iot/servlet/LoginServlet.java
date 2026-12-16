//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by Fernflower decompiler)
//

package com.iot.servlet;

import com.iot.dao.UserDao;
import com.iot.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({"/login"})
public class LoginServlet extends HttpServlet {
    public LoginServlet() {
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String error = null;

        try {
            UserDao dao = new UserDao();
            User user = dao.findByUsernameAndPassword(username, password);
            if (user != null) {
                req.getSession().setAttribute("loginUser", user);
                resp.sendRedirect("iotAdmin.jsp");
                return;
            }

            error = "用户名或密码错误";
        } catch (Exception e) {
            error = "数据库连接失败：" + e.getMessage();
        }

        req.setAttribute("error", error);
        req.getRequestDispatcher("login.jsp").forward(req, resp);
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("login.jsp").forward(req, resp);
    }
}

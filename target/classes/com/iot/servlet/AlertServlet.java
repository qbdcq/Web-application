//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by Fernflower decompiler)
//

package com.iot.servlet;

import com.iot.dao.AlertDao;
import com.iot.entity.Alert;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet({"/alert"})
public class AlertServlet extends HttpServlet {
    private final AlertDao alertDao = new AlertDao();

    public AlertServlet() {
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        try {
            List<Alert> alerts = this.alertDao.findAll();
            req.setAttribute("alerts", alerts);
            String action = req.getParameter("action");
            if ("handle".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                this.alertDao.markHandled(id);
                resp.sendRedirect("alert");
                return;
            }

            req.getRequestDispatcher("alertList.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("alertList.jsp").forward(req, resp);
        }

    }
}

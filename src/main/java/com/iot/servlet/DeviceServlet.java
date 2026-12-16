package com.iot.servlet;

import com.iot.dao.DeviceDao;
import com.iot.entity.Device;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/device")
public class DeviceServlet extends HttpServlet {

    private final DeviceDao deviceDao = new DeviceDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if (action == null) action = "list";
        try {
            switch (action) {
                case "list":
                    List<Device> devices = deviceDao.findAll();
                    req.setAttribute("devices", devices);
                    req.getRequestDispatcher("deviceList.jsp").forward(req, resp);
                    break;
                case "addForm":
                    req.getRequestDispatcher("deviceForm.jsp").forward(req, resp);
                    break;
                case "delete":
                    int id = Integer.parseInt(req.getParameter("id"));
                    deviceDao.delete(id);
                    resp.sendRedirect("device?action=list");
                    break;
                case "editForm":
                    int eid = Integer.parseInt(req.getParameter("id"));
                    Device d = deviceDao.findById(eid);
                    req.setAttribute("device", d);
                    req.getRequestDispatcher("deviceEdit.jsp").forward(req, resp);
                    break;
                default:
                    resp.sendRedirect("device?action=list");
            }
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("deviceList.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        try {
            Device d = new Device();
            d.setName(req.getParameter("name"));
            d.setLocation(req.getParameter("location"));
            d.setType(req.getParameter("type"));
            d.setStatus(req.getParameter("status") != null ? 1 : 0);

            if ("add".equals(action)) {
                deviceDao.add(d);
            } else if ("update".equals(action)) {
                d.setId(Integer.parseInt(req.getParameter("id")));
                deviceDao.update(d);
            }
            resp.sendRedirect("device?action=list");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("deviceForm.jsp").forward(req, resp);
        }
    }
}

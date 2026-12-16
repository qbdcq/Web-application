//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by Fernflower decompiler)
//

package com.iot.servlet;

import com.iot.dao.AlertDao;
import com.iot.dao.DeviceDao;
import com.iot.dao.SensorDataDao;
import com.iot.entity.Alert;
import com.iot.entity.Device;
import com.iot.entity.SensorData;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet({"/sensor"})
public class SensorDataServlet extends HttpServlet {
    private final SensorDataDao dataDao = new SensorDataDao();
    private final DeviceDao deviceDao = new DeviceDao();
    private final AlertDao alertDao = new AlertDao();
    private static final double TEMP_THRESHOLD = (double)35.0F;
    private static final double HUMID_THRESHOLD = (double)80.0F;

    public SensorDataServlet() {
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "addForm":
                    List<Device> devices = this.deviceDao.findAll();
                    req.setAttribute("devices", devices);
                    req.getRequestDispatcher("sensorForm.jsp").forward(req, resp);
                    return;
                case "list":
                    List<SensorData> dataList = this.dataDao.findAll();
                    req.setAttribute("dataList", dataList);
                    req.getRequestDispatcher("sensorList.jsp").forward(req, resp);
                    return;
            }

            resp.sendRedirect("sensor?action=list");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("sensorList.jsp").forward(req, resp);
        }

    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        try {
            int deviceId = Integer.parseInt(req.getParameter("deviceId"));
            double temp = Double.parseDouble(req.getParameter("temperature"));
            double humid = Double.parseDouble(req.getParameter("humidity"));
            SensorData data = new SensorData();
            data.setDeviceId(deviceId);
            data.setTemperature(temp);
            data.setHumidity(humid);
            this.dataDao.add(data);
            Device d = this.deviceDao.findById(deviceId);
            String msg = null;
            if (temp > (double)35.0F) {
                msg = "温度" + temp + "°C超过阈值" + (double)35.0F + "°C";
            } else if (humid > (double)80.0F) {
                msg = "湿度" + humid + "%超过阈值" + (double)80.0F + "%";
            }

            if (msg != null) {
                Alert a = new Alert();
                a.setDeviceId(deviceId);
                a.setLevel("警告");
                a.setMessage((d != null ? d.getName() : "设备" + deviceId) + " " + msg);
                this.alertDao.add(a);
            }

            resp.sendRedirect("sensor?action=list");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("sensorForm.jsp").forward(req, resp);
        }

    }
}

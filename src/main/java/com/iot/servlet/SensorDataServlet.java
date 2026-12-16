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

@WebServlet("/sensor")
public class SensorDataServlet extends HttpServlet {

    private final SensorDataDao dataDao = new SensorDataDao();
    private final DeviceDao deviceDao = new DeviceDao();
    private final AlertDao alertDao = new AlertDao();

    private static final double TEMP_THRESHOLD = 35.0;
    private static final double HUMID_THRESHOLD = 80.0;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "list":
                    List<SensorData> dataList = dataDao.findAll();
                    req.setAttribute("dataList", dataList);
                    req.getRequestDispatcher("sensorList.jsp").forward(req, resp);
                    break;
                case "addForm":
                    List<Device> devices = deviceDao.findAll();
                    req.setAttribute("devices", devices);
                    req.getRequestDispatcher("sensorForm.jsp").forward(req, resp);
                    break;
                default:
                    resp.sendRedirect("sensor?action=list");
            }
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("sensorList.jsp").forward(req, resp);
        }
    }

    @Override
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
            dataDao.add(data);

            // 阈值判断 → 自动生成告警
            Device d = deviceDao.findById(deviceId);
            String msg = null;
            if (temp > TEMP_THRESHOLD) {
                msg = "温度" + temp + "°C超过阈值" + TEMP_THRESHOLD + "°C";
            } else if (humid > HUMID_THRESHOLD) {
                msg = "湿度" + humid + "%超过阈值" + HUMID_THRESHOLD + "%";
            }
            if (msg != null) {
                Alert a = new Alert();
                a.setDeviceId(deviceId);
                a.setLevel("警告");
                a.setMessage((d != null ? d.getName() : "设备" + deviceId) + " " + msg);
                alertDao.add(a);
            }

            resp.sendRedirect("sensor?action=list");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("sensorForm.jsp").forward(req, resp);
        }
    }
}

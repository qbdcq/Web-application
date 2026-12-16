package com.iot.dao;

import com.iot.entity.SensorData;
import com.iot.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SensorDataDao {

    public List<SensorData> findByDeviceId(int deviceId) throws SQLException {
        List<SensorData> list = new ArrayList<>();
        String sql = "select * from sensor_data where device_id = ? order by ts desc";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, deviceId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(toData(rs));
            }
        }
        return list;
    }

    public List<SensorData> findAll() throws SQLException {
        List<SensorData> list = new ArrayList<>();
        String sql = "select * from sensor_data order by ts desc limit 100";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(toData(rs));
        }
        return list;
    }

    public boolean add(SensorData data) throws SQLException {
        String sql = "insert into sensor_data(device_id, temperature, humidity) values(?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, data.getDeviceId());
            ps.setDouble(2, data.getTemperature());
            ps.setDouble(3, data.getHumidity());
            return ps.executeUpdate() == 1;
        }
    }

    private SensorData toData(ResultSet rs) throws SQLException {
        SensorData d = new SensorData();
        d.setId(rs.getInt("id"));
        d.setDeviceId(rs.getInt("device_id"));
        d.setTs(rs.getTimestamp("ts"));
        d.setTemperature(rs.getDouble("temperature"));
        d.setHumidity(rs.getDouble("humidity"));
        return d;
    }
}

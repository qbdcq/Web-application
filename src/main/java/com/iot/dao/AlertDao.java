package com.iot.dao;

import com.iot.entity.Alert;
import com.iot.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AlertDao {

    public List<Alert> findAll() throws SQLException {
        List<Alert> list = new ArrayList<>();
        String sql = "select * from alerts order by handled asc, ts desc";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(toAlert(rs));
        }
        return list;
    }

    public boolean add(Alert a) throws SQLException {
        String sql = "insert into alerts(device_id, level, message) values(?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, a.getDeviceId());
            ps.setString(2, a.getLevel());
            ps.setString(3, a.getMessage());
            return ps.executeUpdate() == 1;
        }
    }

    public boolean markHandled(int id) throws SQLException {
        String sql = "update alerts set handled = 1 where id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        }
    }

    private Alert toAlert(ResultSet rs) throws SQLException {
        Alert a = new Alert();
        a.setId(rs.getInt("id"));
        a.setDeviceId(rs.getInt("device_id"));
        a.setLevel(rs.getString("level"));
        a.setMessage(rs.getString("message"));
        a.setTs(rs.getTimestamp("ts"));
        a.setHandled(rs.getInt("handled"));
        return a;
    }
}

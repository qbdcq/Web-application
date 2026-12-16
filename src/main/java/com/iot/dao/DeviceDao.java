package com.iot.dao;

import com.iot.entity.Device;
import com.iot.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DeviceDao {

    public List<Device> findAll() throws SQLException {
        List<Device> list = new ArrayList<>();
        String sql = "select * from devices order by id";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(toDevice(rs));
            }
        }
        return list;
    }

    public Device findById(int id) throws SQLException {
        String sql = "select * from devices where id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? toDevice(rs) : null;
            }
        }
    }

    public boolean add(Device d) throws SQLException {
        String sql = "insert into devices(name, location, type, status) values(?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, d.getName());
            ps.setString(2, d.getLocation());
            ps.setString(3, d.getType());
            ps.setInt(4, d.getStatus());
            return ps.executeUpdate() == 1;
        }
    }

    public boolean update(Device d) throws SQLException {
        String sql = "update devices set name=?, location=?, type=?, status=? where id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, d.getName());
            ps.setString(2, d.getLocation());
            ps.setString(3, d.getType());
            ps.setInt(4, d.getStatus());
            ps.setInt(5, d.getId());
            return ps.executeUpdate() == 1;
        }
    }

    public boolean delete(int id) throws SQLException {
        String sql = "delete from devices where id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        }
    }

    private Device toDevice(ResultSet rs) throws SQLException {
        Device d = new Device();
        d.setId(rs.getInt("id"));
        d.setName(rs.getString("name"));
        d.setLocation(rs.getString("location"));
        d.setType(rs.getString("type"));
        d.setStatus(rs.getInt("status"));
        return d;
    }
}

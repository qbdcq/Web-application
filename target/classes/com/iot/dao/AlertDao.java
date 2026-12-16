//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by Fernflower decompiler)
//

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
    public AlertDao() {
    }

    public List<Alert> findAll() throws SQLException {
        List<Alert> list = new ArrayList();
        String sql = "select * from alerts order by handled asc, ts desc";
        Throwable var3 = null;
        Object var4 = null;

        try {
            Connection conn = DBUtil.getConnection();

            try {
                PreparedStatement ps = conn.prepareStatement(sql);

                try {
                    ResultSet rs = ps.executeQuery();

                    try {
                        while(rs.next()) {
                            list.add(this.toAlert(rs));
                        }
                    } finally {
                        if (rs != null) {
                            rs.close();
                        }

                    }
                } catch (Throwable var25) {
                    if (var3 == null) {
                        var3 = var25;
                    } else if (var3 != var25) {
                        var3.addSuppressed(var25);
                    }

                    if (ps != null) {
                        ps.close();
                    }

                    throw var3;
                }

                if (ps != null) {
                    ps.close();
                }
            } catch (Throwable var26) {
                if (var3 == null) {
                    var3 = var26;
                } else if (var3 != var26) {
                    var3.addSuppressed(var26);
                }

                if (conn != null) {
                    conn.close();
                }

                throw var3;
            }

            if (conn != null) {
                conn.close();
            }

            return list;
        } catch (Throwable var27) {
            if (var3 == null) {
                var3 = var27;
            } else if (var3 != var27) {
                var3.addSuppressed(var27);
            }

            throw var3;
        }
    }

    public boolean add(Alert a) throws SQLException {
        String sql = "insert into alerts(device_id, level, message) values(?,?,?)";
        Throwable var3 = null;
        Object var4 = null;

        try {
            Connection conn = DBUtil.getConnection();

            boolean var10000;
            try {
                PreparedStatement ps = conn.prepareStatement(sql);

                try {
                    ps.setInt(1, a.getDeviceId());
                    ps.setString(2, a.getLevel());
                    ps.setString(3, a.getMessage());
                    var10000 = ps.executeUpdate() == 1;
                } finally {
                    if (ps != null) {
                        ps.close();
                    }

                }
            } catch (Throwable var17) {
                if (var3 == null) {
                    var3 = var17;
                } else if (var3 != var17) {
                    var3.addSuppressed(var17);
                }

                if (conn != null) {
                    conn.close();
                }

                throw var3;
            }

            if (conn != null) {
                conn.close();
            }

            return var10000;
        } catch (Throwable var18) {
            if (var3 == null) {
                var3 = var18;
            } else if (var3 != var18) {
                var3.addSuppressed(var18);
            }

            throw var3;
        }
    }

    public boolean markHandled(int id) throws SQLException {
        String sql = "update alerts set handled = 1 where id = ?";
        Throwable var3 = null;
        Object var4 = null;

        try {
            Connection conn = DBUtil.getConnection();

            boolean var10000;
            try {
                PreparedStatement ps = conn.prepareStatement(sql);

                try {
                    ps.setInt(1, id);
                    var10000 = ps.executeUpdate() == 1;
                } finally {
                    if (ps != null) {
                        ps.close();
                    }

                }
            } catch (Throwable var17) {
                if (var3 == null) {
                    var3 = var17;
                } else if (var3 != var17) {
                    var3.addSuppressed(var17);
                }

                if (conn != null) {
                    conn.close();
                }

                throw var3;
            }

            if (conn != null) {
                conn.close();
            }

            return var10000;
        } catch (Throwable var18) {
            if (var3 == null) {
                var3 = var18;
            } else if (var3 != var18) {
                var3.addSuppressed(var18);
            }

            throw var3;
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

//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by Fernflower decompiler)
//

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
    public SensorDataDao() {
    }

    public List<SensorData> findByDeviceId(int deviceId) throws SQLException {
        List<SensorData> list = new ArrayList();
        String sql = "select * from sensor_data where device_id = ? order by ts desc";
        Throwable var4 = null;
        Object var5 = null;

        try {
            Connection conn = DBUtil.getConnection();

            try {
                PreparedStatement ps = conn.prepareStatement(sql);

                try {
                    ps.setInt(1, deviceId);
                    Throwable var8 = null;
                    Object var9 = null;

                    try {
                        ResultSet rs = ps.executeQuery();

                        try {
                            while(rs.next()) {
                                list.add(this.toData(rs));
                            }
                        } finally {
                            if (rs != null) {
                                rs.close();
                            }

                        }
                    } catch (Throwable var37) {
                        if (var8 == null) {
                            var8 = var37;
                        } else if (var8 != var37) {
                            var8.addSuppressed(var37);
                        }

                        throw var8;
                    }
                } finally {
                    if (ps != null) {
                        ps.close();
                    }

                }
            } catch (Throwable var39) {
                if (var4 == null) {
                    var4 = var39;
                } else if (var4 != var39) {
                    var4.addSuppressed(var39);
                }

                if (conn != null) {
                    conn.close();
                }

                throw var4;
            }

            if (conn != null) {
                conn.close();
            }

            return list;
        } catch (Throwable var40) {
            if (var4 == null) {
                var4 = var40;
            } else if (var4 != var40) {
                var4.addSuppressed(var40);
            }

            throw var4;
        }
    }

    public List<SensorData> findAll() throws SQLException {
        List<SensorData> list = new ArrayList();
        String sql = "select * from sensor_data order by ts desc limit 100";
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
                            list.add(this.toData(rs));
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

    public boolean add(SensorData data) throws SQLException {
        String sql = "insert into sensor_data(device_id, temperature, humidity) values(?,?,?)";
        Throwable var3 = null;
        Object var4 = null;

        try {
            Connection conn = DBUtil.getConnection();

            boolean var10000;
            try {
                PreparedStatement ps = conn.prepareStatement(sql);

                try {
                    ps.setInt(1, data.getDeviceId());
                    ps.setDouble(2, data.getTemperature());
                    ps.setDouble(3, data.getHumidity());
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

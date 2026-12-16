//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by Fernflower decompiler)
//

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
    public DeviceDao() {
    }

    public List<Device> findAll() throws SQLException {
        List<Device> list = new ArrayList();
        String sql = "select * from devices order by id";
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
                            list.add(this.toDevice(rs));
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

    public Device findById(int id) throws SQLException {
        String sql = "select * from devices where id = ?";
        Throwable var3 = null;
        Object var4 = null;

        try {
            Connection conn = DBUtil.getConnection();

            Object var10000;
            try {
                PreparedStatement ps = conn.prepareStatement(sql);

                try {
                    ps.setInt(1, id);
                    Throwable var7 = null;
                    Object var8 = null;

                    try {
                        ResultSet rs;
                        var10000 = rs = ps.executeQuery();

                        try {
                            var10000 = rs.next() ? this.toDevice(rs) : null;
                        } finally {
                            if (rs != null) {
                                rs.close();
                            }

                        }
                    } catch (Throwable var36) {
                        if (var7 == null) {
                            var7 = var36;
                        } else if (var7 != var36) {
                            var7.addSuppressed(var36);
                        }

                        throw var7;
                    }
                } finally {
                    if (ps != null) {
                        ps.close();
                    }

                }
            } catch (Throwable var38) {
                if (var3 == null) {
                    var3 = var38;
                } else if (var3 != var38) {
                    var3.addSuppressed(var38);
                }

                if (conn != null) {
                    conn.close();
                }

                throw var3;
            }

            if (conn != null) {
                conn.close();
            }

            return (Device)var10000;
        } catch (Throwable var39) {
            if (var3 == null) {
                var3 = var39;
            } else if (var3 != var39) {
                var3.addSuppressed(var39);
            }

            throw var3;
        }
    }

    public boolean add(Device d) throws SQLException {
        String sql = "insert into devices(name, location, type, status) values(?,?,?,?)";
        Throwable var3 = null;
        Object var4 = null;

        try {
            Connection conn = DBUtil.getConnection();

            boolean var10000;
            try {
                PreparedStatement ps = conn.prepareStatement(sql);

                try {
                    ps.setString(1, d.getName());
                    ps.setString(2, d.getLocation());
                    ps.setString(3, d.getType());
                    ps.setInt(4, d.getStatus());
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

    public boolean update(Device d) throws SQLException {
        String sql = "update devices set name=?, location=?, type=?, status=? where id=?";
        Throwable var3 = null;
        Object var4 = null;

        try {
            Connection conn = DBUtil.getConnection();

            boolean var10000;
            try {
                PreparedStatement ps = conn.prepareStatement(sql);

                try {
                    ps.setString(1, d.getName());
                    ps.setString(2, d.getLocation());
                    ps.setString(3, d.getType());
                    ps.setInt(4, d.getStatus());
                    ps.setInt(5, d.getId());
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

    public boolean delete(int id) throws SQLException {
        String sql = "delete from devices where id = ?";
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

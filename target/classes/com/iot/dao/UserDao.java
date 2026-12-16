//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by Fernflower decompiler)
//

package com.iot.dao;

import com.iot.entity.User;
import com.iot.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDao {
    public UserDao() {
    }

    public User findByUsernameAndPassword(String username, String password) throws Exception {
        String sql = "select * from users where username = ? and password = ?";
        Throwable var4 = null;
        Object var5 = null;

        try {
            Connection conn = DBUtil.getConnection();

            Object var10000;
            label649: {
                try {
                    PreparedStatement ps = conn.prepareStatement(sql);

                    try {
                        ps.setString(1, username);
                        ps.setString(2, password);
                        Throwable var8 = null;
                        Object var9 = null;

                        try {
                            ResultSet rs;
                            var10000 = rs = ps.executeQuery();

                            try {
                                var10000 = rs.next();
                                if (var10000 != false) {
                                    User u = new User();
                                    u.setId(rs.getInt("id"));
                                    u.setUsername(rs.getString("username"));
                                    u.setNickname(rs.getString("nickname"));
                                    var10000 = u;
                                    break label649;
                                }
                            } finally {
                                if (rs != null) {
                                    rs.close();
                                }

                            }
                        } catch (Throwable var38) {
                            if (var8 == null) {
                                var8 = var38;
                            } else if (var8 != var38) {
                                var8.addSuppressed(var38);
                            }

                            throw var8;
                        }
                    } finally {
                        if (ps != null) {
                            ps.close();
                        }

                    }
                } catch (Throwable var40) {
                    if (var4 == null) {
                        var4 = var40;
                    } else if (var4 != var40) {
                        var4.addSuppressed(var40);
                    }

                    if (conn != null) {
                        conn.close();
                    }

                    throw var4;
                }

                if (conn != null) {
                    conn.close();
                }

                return null;
            }

            if (conn != null) {
                conn.close();
            }

            return (User)var10000;
        } catch (Throwable var41) {
            if (var4 == null) {
                var4 = var41;
            } else if (var4 != var41) {
                var4.addSuppressed(var41);
            }

            throw var4;
        }
    }
}

package com.ncist.service;

import com.ncist.entity.Student;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/** 学生管理业务 JavaBean，封装 JDBC 增删改查。 */
public class StudentService {
    private static final String DRIVER = "com.microsoft.sqlserver.jdbc.SQLServerDriver";
    private static final String URL = "jdbc:sqlserver://localhost:1433;databaseName=XSDB;encrypt=true;trustServerCertificate=true;integratedSecurity=true";

    private Connection openConnection() throws SQLException {
        try {
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            throw new SQLException("未找到 SQL Server JDBC 驱动", e);
        }
        return DriverManager.getConnection(URL);
    }

    public List<Student> findAll() throws SQLException {
        List<Student> students = new ArrayList<Student>();
        String sql = "SELECT id, name, sex, age, grade FROM student ORDER BY id";
        try (Connection conn = openConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                students.add(new Student(rs.getString("id"), rs.getString("name"),
                        rs.getString("sex"), rs.getInt("age"), rs.getFloat("grade")));
            }
        }
        return students;
    }

    public Student findById(String id) throws SQLException {
        String sql = "SELECT id, name, sex, age, grade FROM student WHERE id = ?";
        try (Connection conn = openConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new Student(rs.getString("id"), rs.getString("name"),
                            rs.getString("sex"), rs.getInt("age"), rs.getFloat("grade"));
                }
            }
        }
        return null;
    }

    public boolean add(Student student) throws SQLException {
        String sql = "INSERT INTO student (id, name, sex, age, grade) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = openConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            bindStudent(stmt, student);
            return stmt.executeUpdate() == 1;
        }
    }

    public boolean update(Student student) throws SQLException {
        String sql = "UPDATE student SET name = ?, sex = ?, age = ?, grade = ? WHERE id = ?";
        try (Connection conn = openConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, student.getName());
            stmt.setString(2, student.getSex());
            stmt.setInt(3, student.getAge());
            stmt.setFloat(4, student.getGrade());
            stmt.setString(5, student.getId());
            return stmt.executeUpdate() == 1;
        }
    }

    public boolean delete(String id) throws SQLException {
        String sql = "DELETE FROM student WHERE id = ?";
        try (Connection conn = openConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, id);
            return stmt.executeUpdate() == 1;
        }
    }

    private void bindStudent(PreparedStatement stmt, Student student) throws SQLException {
        stmt.setString(1, student.getId());
        stmt.setString(2, student.getName());
        stmt.setString(3, student.getSex());
        stmt.setInt(4, student.getAge());
        stmt.setFloat(5, student.getGrade());
    }
}

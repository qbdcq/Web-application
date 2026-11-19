package com.ncist.dao;

import com.ncist.bean.Student;
import com.ncist.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class StudentDao {

    public List<Student> getAllStudents() throws SQLException {
        List<Student> list = new ArrayList<Student>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("select * from student");
            rs = pstmt.executeQuery();
            while (rs.next()) {
                list.add(rowToStudent(rs));
            }
            return list;
        } finally {
            DBUtil.close(rs, pstmt, conn);
        }
    }

    public Student getStudentById(String id) throws SQLException {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("select * from student where id=?");
            pstmt.setString(1, id);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                return rowToStudent(rs);
            }
            return null;
        } finally {
            DBUtil.close(rs, pstmt, conn);
        }
    }

    public boolean addStudent(Student stu) throws SQLException {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "insert into student values(?,?,?,?,?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, stu.getId());
            pstmt.setString(2, stu.getName());
            pstmt.setString(3, stu.getSex());
            pstmt.setInt(4, stu.getAge());
            pstmt.setFloat(5, stu.getGrade());
            return pstmt.executeUpdate() == 1;
        } finally {
            DBUtil.close(null, pstmt, conn);
        }
    }

    public boolean deleteStudent(String id) throws SQLException {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("delete from student where id=?");
            pstmt.setString(1, id);
            return pstmt.executeUpdate() == 1;
        } finally {
            DBUtil.close(null, pstmt, conn);
        }
    }

    public boolean updateStudent(Student stu) throws SQLException {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            String sql = "update student set name=?, sex=?, age=?, grade=? where id=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, stu.getName());
            pstmt.setString(2, stu.getSex());
            pstmt.setInt(3, stu.getAge());
            pstmt.setFloat(4, stu.getGrade());
            pstmt.setString(5, stu.getId());
            return pstmt.executeUpdate() == 1;
        } finally {
            DBUtil.close(null, pstmt, conn);
        }
    }

    private Student rowToStudent(ResultSet rs) throws SQLException {
        Student stu = new Student();
        stu.setId(rs.getString("id"));
        stu.setName(rs.getString("name"));
        stu.setSex(rs.getString("sex"));
        stu.setAge(rs.getInt("age"));
        stu.setGrade(rs.getFloat("grade"));
        return stu;
    }
}
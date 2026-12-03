package com.ncist.servlet;

import java.io.IOException;
import java.util.List;

import com.ncist.bean.Student;
import com.ncist.dao.StudentDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/student")
public class StudentServlet extends HttpServlet {

    private StudentDao dao = new StudentDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        String action = request.getParameter("action");
        if (action == null || action.trim().length() == 0) {
            action = "list";
        }

        switch (action) {
            case "add":
                add(request, response);
                break;
            case "delete":
                delete(request, response);
                break;
            case "update":
                update(request, response);
                break;
            case "addForm":
                request.getRequestDispatcher("addStudent.jsp").forward(request, response);
                break;
            case "deleteForm":
                listAll(request, response, "deleteStudent.jsp");
                break;
            case "updateForm":
                listAll(request, response, "updateStudent.jsp");
                break;
            case "editForm":
                editForm(request, response);
                break;
            default:
                listAll(request, response, "lookStudent.jsp");
                break;
        }
    }

    private void listAll(HttpServletRequest request, HttpServletResponse response, String jsp)
            throws ServletException, IOException {
        try {
            List<Student> students = dao.getAllStudents();
            request.setAttribute("students", students);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
        }
        request.getRequestDispatcher(jsp).forward(request, response);
    }

    private void editForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String id = request.getParameter("id");
        try {
            Student stu = dao.getStudentById(id);
            request.setAttribute("stu", stu);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
        }
        request.getRequestDispatcher("updateStudentCheck.jsp").forward(request, response);
    }

    private void add(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Student stu = new Student();
            stu.setId(request.getParameter("id"));
            stu.setName(request.getParameter("name"));
            stu.setSex(request.getParameter("sex"));
            stu.setAge(Integer.parseInt(request.getParameter("age")));
            stu.setGrade(Float.parseFloat(request.getParameter("grade")));
            if (dao.addStudent(stu)) {
                response.sendRedirect("student?action=list");
            } else {
                request.setAttribute("message", "添加失败，请检查学号是否已存在");
                request.getRequestDispatcher("addStudent.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("message", "年龄或成绩必须为数字");
            request.getRequestDispatcher("addStudent.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "数据库错误：" + e.getMessage());
            request.getRequestDispatcher("addStudent.jsp").forward(request, response);
        }
    }

    private void delete(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String id = request.getParameter("id");
        try {
            dao.deleteStudent(id);
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("student?action=deleteForm");
    }

    private void update(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String id = request.getParameter("id");
        try {
            Student stu = new Student();
            stu.setId(id);
            stu.setName(request.getParameter("name"));
            stu.setSex(request.getParameter("sex"));
            stu.setAge(Integer.parseInt(request.getParameter("age")));
            stu.setGrade(Float.parseFloat(request.getParameter("grade")));
            if (dao.updateStudent(stu)) {
                response.sendRedirect("student?action=list");
            } else {
                request.setAttribute("message", "修改失败，请检查学号");
                request.setAttribute("stu", dao.getStudentById(id));
                request.getRequestDispatcher("updateStudentCheck.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("message", "年龄或成绩必须为数字");
            request.setAttribute("stu", lookupStudent(id));
            request.getRequestDispatcher("updateStudentCheck.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "数据库错误：" + e.getMessage());
            request.setAttribute("stu", lookupStudent(id));
            request.getRequestDispatcher("updateStudentCheck.jsp").forward(request, response);
        }
    }

    private Student lookupStudent(String id) {
        try {
            return dao.getStudentById(id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
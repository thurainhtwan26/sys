package com.example.servlet;

import com.example.dao.StudentDAO;
import com.example.model.Student;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "StudentServlet", urlPatterns = {"", "/"})
public class StudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

	@Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                request.getRequestDispatcher("/WEB-INF/views/form.jsp").forward(request, response);
                break;
            case "edit":
                int editId = Integer.parseInt(request.getParameter("id"));
                Student student = StudentDAO.get(editId);
                request.setAttribute("student", student);
                request.getRequestDispatcher("/WEB-INF/views/form.jsp").forward(request, response);
                break;
            case "delete":
                int deleteId = Integer.parseInt(request.getParameter("id"));
                StudentDAO.delete(deleteId);
                response.sendRedirect(request.getContextPath() + "/");
                break;
            case "json":
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().println(toJson(StudentDAO.getAll()));
                break;
            default:
                request.setAttribute("students", StudentDAO.getAll());
                request.getRequestDispatcher("/WEB-INF/views/list.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        String yearStr = request.getParameter("year");

        if (name == null || name.isEmpty() || email == null || email.isEmpty() || 
            course == null || yearStr == null || yearStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/");
            return;
        }

        int year = Integer.parseInt(yearStr);

        if (idStr == null || idStr.isEmpty()) {
            StudentDAO.add(new Student(0, name, email, course, year));
        } else {
            int id = Integer.parseInt(idStr);
            StudentDAO.update(new Student(id, name, email, course, year));
        }

        response.sendRedirect(request.getContextPath() + "/");
    }

    private String toJson(List<Student> students) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < students.size(); i++) {
            Student s = students.get(i);
            if (i > 0) sb.append(",");
            sb.append(String.format(
                "{\"id\":%d,\"name\":\"%s\",\"email\":\"%s\",\"course\":\"%s\",\"year\":%d}",
                s.getId(), s.getName(), s.getEmail(), s.getCourse(), s.getYear()
            ));
        }
        sb.append("]");
        return sb.toString();
    }
}

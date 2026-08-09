<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.Student" %>
<%@ page import="java.util.List" %>
<%
    @SuppressWarnings("unchecked")
    List<Student> students = (List<Student>) request.getAttribute("students");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management System</title>
    <link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head>
<body>
<div class="container">
    <header>
        <h1>🎓 Student Management System</h1>
        <a href="<%=ctx%>/?action=new" class="btn btn-primary">+ Add Student</a>
    </header>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Course</th>
                <th>Year</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <% if (students != null && !students.isEmpty()) { %>
            <% for (Student s : students) { %>
            <tr>
                <td><%=s.getId()%></td>
                <td><%=s.getName()%></td>
                <td><%=s.getEmail()%></td>
                <td><%=s.getCourse()%></td>
                <td>Year <%=s.getYear()%></td>
                <td class="actions">
                    <a href="<%=ctx%>/?action=edit&id=<%=s.getId()%>" class="btn btn-sm btn-edit">Edit</a>
                    <a href="<%=ctx%>/?action=delete&id=<%=s.getId()%>" class="btn btn-sm btn-delete"
                       onclick="return confirm('Delete <%=s.getName()%>?')">Delete</a>
                </td>
            </tr>
            <% } %>
        <% } else { %>
            <tr><td colspan="6" class="empty">No students found. Click "Add Student" to create one.</td></tr>
        <% } %>
        </tbody>
    </table>

    <footer>
        <p>Student Management System &mdash; JSP/Servlet Demo</p>
    </footer>
</div>
</body>
</html>

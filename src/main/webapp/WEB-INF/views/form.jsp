<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.Student" %>
<%
    Student student = (Student) request.getAttribute("student");
    boolean isEdit = (student != null);
    String ctx = request.getContextPath();

    String name = isEdit ? student.getName() : "";
    String email = isEdit ? student.getEmail() : "";
    String course = isEdit ? student.getCourse() : "Computer Science";
    int year = isEdit ? student.getYear() : 1;
    int id = isEdit ? student.getId() : 0;

    String[] courses = {"Computer Science", "Mathematics", "Physics", "Chemistry", "Biology", "Engineering", "Business", "Arts"};
    int[] years = {1, 2, 3, 4};
    String[] yearLabels = {"Year 1 (Freshman)", "Year 2 (Sophomore)", "Year 3 (Junior)", "Year 4 (Senior)"};
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%=isEdit ? "Edit" : "Add"%> Student</title>
    <link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head>
<body>
<div class="container">
    <header>
        <h1><%=isEdit ? "✏️ Edit Student" : "➕ Add Student"%></h1>
    </header>

    <form action="<%=ctx%>/" method="post" class="form">
        <% if (isEdit) { %>
            <input type="hidden" name="id" value="<%=id%>">
        <% } %>

        <div class="form-group">
            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" value="<%=name%>" required placeholder="John Doe">
        </div>

        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" value="<%=email%>" required placeholder="john@example.com">
        </div>

        <div class="form-group">
            <label for="course">Course</label>
            <select id="course" name="course" required>
                <% for (String c : courses) { %>
                    <option value="<%=c%>" <%=c.equals(course) ? "selected" : ""%>><%=c%></option>
                <% } %>
            </select>
        </div>

        <div class="form-group">
            <label for="year">Year</label>
            <select id="year" name="year" required>
                <% for (int i = 0; i < years.length; i++) { %>
                    <option value="<%=years[i]%>" <%=years[i] == year ? "selected" : ""%>><%=yearLabels[i]%></option>
                <% } %>
            </select>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-primary">Save</button>
            <a href="<%=ctx%>/" class="btn btn-cancel">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>

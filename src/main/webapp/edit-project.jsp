<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="com.codtech.model.Project" %>
<%@ page import="com.codtech.model.User" %>

<%
User user = (User) session.getAttribute("loggedInUser");

if (user == null) {
response.sendRedirect("login.jsp");
return;
}

Project project = (Project) request.getAttribute("project");

if (project == null) {
response.sendRedirect("viewProjects");
return;
}
%>

\<!DOCTYPE html>

\<html> \<head> \<meta charset="UTF-8"> \<title>Edit Project\</title> \<link rel="stylesheet" href="css/style.css">

\<style> .edit-box {     background: white;     max-width: 650px;     margin: 35px auto;     padding: 35px;     border-radius: 16px;     box-shadow: 0 5px 20px rgba(0,0,0,0.07); }  .edit-box h1 {     color: #1e293b;     margin-bottom: 8px; }  .description {     color: #64748b;     margin-bottom: 28px; }  .form-group {     margin-bottom: 22px; }  .form-group label {     display: block;     margin-bottom: 9px;     font-weight: 600;     color: #334155; }  .form-group input, .form-group textarea, .form-group select {     width: 100%;     padding: 13px;     border: 1px solid #cbd5e1;     border-radius: 8px;     font-size: 14px;     outline: none;     background: white; }  .form-group input\:focus, .form-group textarea\:focus, .form-group select\:focus {     border-color: #2563eb;     box-shadow: 0 0 0 3px rgba(37,99,235,0.1); }  .form-group textarea {     height: 110px;     resize: vertical; }  .update-btn {     background: #2563eb;     color: white;     border: none;     padding: 13px 25px;     border-radius: 8px;     cursor: pointer;     font-size: 15px;     font-weight: 600; }  .update-btn\:hover {     background: #1d4ed8; }  .back-link {     display: inline-block;     margin-top: 22px;     color: #2563eb;     text-decoration: none;     font-weight: 600; }  .dashboard-link {     background: #475569;     color: white;     padding: 10px 18px;     border-radius: 6px;     text-decoration: none; }  @media (max-width: 600px) {     .edit-box {         margin: 20px 10px;         padding: 22px;     } } \</style>

\</head>

\<body>

\<header class="header">
&#x20;   \<h2>Project Management System\</h2>
&#x20;   \<a href="viewProjects" class="dashboard-link">Back to Projects\</a>
\</header>

\<div class="container">

```
<div class="edit-box">

    <h1>Edit Project</h1>

    <p class="description">
        Update your project details below.
    </p>

    <form action="editProject" method="post">

        <input type="hidden" name="projectId"
            value="<%= project.getProjectId() %>">

        <div class="form-group">
            <label>Project Name</label>
            <input type="text" name="projectName"
                value="<%= project.getProjectName() %>" required>
        </div>

        <div class="form-group">
            <label>Description</label>
            <textarea name="description"><%= project.getDescription() %></textarea>
        </div>

        <div class="form-group">
            <label>Start Date</label>
            <input type="date" name="startDate"
                value="<%= project.getStartDate() %>" required>
        </div>

        <div class="form-group">
            <label>End Date</label>
            <input type="date" name="endDate"
                value="<%= project.getEndDate() %>" required>
        </div>

        <div class="form-group">
            <label>Project Status</label>
            <select name="status">
                <option value="Pending"
                    <%= "Pending".equals(project.getStatus()) ? "selected" : "" %>>
                    Pending
                </option>

                <option value="In Progress"
                    <%= "In Progress".equals(project.getStatus()) ? "selected" : "" %>>
                    In Progress
                </option>

                <option value="Completed"
                    <%= "Completed".equals(project.getStatus()) ? "selected" : "" %>>
                    Completed
                </option>
            </select>
        </div>

        <button type="submit" class="update-btn">
            Update Project
        </button>

    </form>

    <a href="viewProjects" class="back-link">
        ← Back to My Projects
    </a>

</div>
```

\</div>

\</body>
\</html>

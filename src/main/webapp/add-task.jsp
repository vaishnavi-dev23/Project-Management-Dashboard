<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="com.codtech.model.User" %>
<%@ page import="com.codtech.model.Project" %>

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

String error = (String) request.getAttribute("error");
%>

\<!DOCTYPE html>

\<html> \<head> \<meta charset="UTF-8"> \<title>Add New Task\</title> \<link rel="stylesheet" href="css/style.css">

\<style> .task-form-box {     background: white;     max-width: 650px;     margin: 35px auto;     padding: 35px;     border-radius: 16px;     box-shadow: 0 5px 20px rgba(0,0,0,0.07); }  .task-form-box h1 {     color: #1e293b;     margin-bottom: 10px; }  .project-name {     color: #64748b;     margin-bottom: 28px; }  .form-group {     margin-bottom: 22px; }  .form-group label {     display: block;     margin-bottom: 9px;     font-weight: 600;     color: #334155; }  .form-group input, .form-group textarea, .form-group select {     width: 100%;     padding: 13px;     border: 1px solid #cbd5e1;     border-radius: 8px;     font-size: 14px;     outline: none;     background: white; }  .form-group input\:focus, .form-group textarea\:focus, .form-group select\:focus {     border-color: #2563eb;     box-shadow: 0 0 0 3px rgba(37,99,235,0.1); }  .form-group textarea {     height: 110px;     resize: vertical; }  .error-message {     color: #dc2626;     background: #fee2e2;     padding: 12px;     border-radius: 7px;     margin-bottom: 20px; }  .add-task-btn {     background: #2563eb;     color: white;     border: none;     padding: 13px 25px;     border-radius: 8px;     cursor: pointer;     font-size: 15px;     font-weight: 600; }  .add-task-btn\:hover {     background: #1d4ed8; }  .back-link {     display: inline-block;     margin-top: 22px;     color: #2563eb;     text-decoration: none;     font-weight: 600; }  @media (max-width: 600px) {     .task-form-box {         margin: 20px 10px;         padding: 22px;     } } \</style>

\</head>

\<body>

\<header class="header">
&#x20;   \<h2>Project Management System\</h2>
&#x20;   \<a href="viewProjects" class="logout">Back to Projects\</a>
\</header>

\<div class="container">


<div class="task-form-box">

    <h1>Add New Task</h1>

    <p class="project-name">
        Project: <strong><%= project.getProjectName() %></strong>
    </p>

    <% if (error != null) { %>
        <p class="error-message"><%= error %></p>
    <% } %>

    <form action="addTask" method="post">

        <input type="hidden" name="projectId"
            value="<%= project.getProjectId() %>">

        <div class="form-group">
            <label>Task Name</label>
            <input type="text" name="taskName"
                placeholder="Enter task name" required>
        </div>

        <div class="form-group">
            <label>Description</label>
            <textarea name="description"
                placeholder="Describe your task"></textarea>
        </div>

        <div class="form-group">
            <label>Priority</label>
            <select name="priority" required>
                <option value="Low">Low</option>
                <option value="Medium" selected>Medium</option>
                <option value="High">High</option>
            </select>
        </div>

        <div class="form-group">
            <label>Status</label>
            <select name="status" required>
                <option value="Pending">Pending</option>
                <option value="In Progress">In Progress</option>
                <option value="Completed">Completed</option>
            </select>
        </div>

        <div class="form-group">
            <label>Due Date</label>
            <input type="date" name="dueDate" required>
        </div>

        <button type="submit" class="add-task-btn">
            Add Task
        </button>

    </form>

    <a href="viewProjects" class="back-link">
        ← Back to Projects
    </a>

</div>

\</div>

\</body>
\</html>

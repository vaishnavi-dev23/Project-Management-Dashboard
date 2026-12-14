<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.codtech.model.Task" %>

<%
Task task = (Task) request.getAttribute("task");

if (task == null) {
    response.sendRedirect("viewProjects");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Task</title>
<link rel="stylesheet" href="css/style.css">

<style>
.task-form-box {
    background: white;
    max-width: 650px;
    margin: 35px auto;
    padding: 35px;
    border-radius: 16px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.07);
}

.task-form-box h1 {
    color: #1e293b;
    margin-bottom: 10px;
}

.description {
    color: #64748b;
    margin-bottom: 28px;
}

.form-group {
    margin-bottom: 22px;
}

.form-group label {
    display: block;
    margin-bottom: 9px;
    font-weight: 600;
    color: #334155;
}

.form-group input,
.form-group textarea,
.form-group select {
    width: 100%;
    padding: 13px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    font-size: 14px;
    outline: none;
    background: white;
}

.form-group input:focus,
.form-group textarea:focus,
.form-group select:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37,99,235,0.1);
}

.form-group textarea {
    height: 110px;
    resize: vertical;
}

.update-btn {
    background: #2563eb;
    color: white;
    border: none;
    padding: 13px 25px;
    border-radius: 8px;
    cursor: pointer;
    font-size: 15px;
    font-weight: 600;
}

.update-btn:hover {
    background: #1d4ed8;
}

.back-link {
    display: inline-block;
    margin-top: 22px;
    color: #2563eb;
    text-decoration: none;
    font-weight: 600;
}

@media (max-width: 600px) {
    .task-form-box {
        margin: 20px 10px;
        padding: 22px;
    }
}
</style>
</head>

<body>

<header class="header">
    <h2>Project Management System</h2>
    <a href="viewTasks?projectId=<%= task.getProjectId() %>"
       class="logout">Back to Tasks</a>
</header>

<div class="container">

    <div class="task-form-box">

        <h1>Edit Task</h1>

        <p class="description">
            Update your task details below.
        </p>

        <form action="editTask" method="post">

            <input type="hidden" name="taskId"
                value="<%= task.getTaskId() %>">

            <input type="hidden" name="projectId"
                value="<%= task.getProjectId() %>">

            <div class="form-group">
                <label>Task Name</label>
                <input type="text" name="taskName"
                    value="<%= task.getTaskName() %>" required>
            </div>

            <div class="form-group">
                <label>Description</label>
                <textarea name="description"><%= task.getDescription() %></textarea>
            </div>

            <div class="form-group">
                <label>Priority</label>
                <select name="priority" required>
                    <option value="Low"
                        <%= "Low".equals(task.getPriority()) ? "selected" : "" %>>
                        Low
                    </option>

                    <option value="Medium"
                        <%= "Medium".equals(task.getPriority()) ? "selected" : "" %>>
                        Medium
                    </option>

                    <option value="High"
                        <%= "High".equals(task.getPriority()) ? "selected" : "" %>>
                        High
                    </option>
                </select>
            </div>

            <div class="form-group">
                <label>Status</label>
                <select name="status" required>
                    <option value="Pending"
                        <%= "Pending".equals(task.getStatus()) ? "selected" : "" %>>
                        Pending
                    </option>

                    <option value="In Progress"
                        <%= "In Progress".equals(task.getStatus()) ? "selected" : "" %>>
                        In Progress
                    </option>

                    <option value="Completed"
                        <%= "Completed".equals(task.getStatus()) ? "selected" : "" %>>
                        Completed
                    </option>
                </select>
            </div>

            <div class="form-group">
                <label>Due Date</label>
                <input type="date" name="dueDate"
                    value="<%= task.getDueDate() %>" required>
            </div>

            <button type="submit" class="update-btn">
                Update Task
            </button>

        </form>

        <a href="viewTasks?projectId=<%= task.getProjectId() %>"
           class="back-link">
            ← Back to Tasks
        </a>

    </div>

</div>

</body>
</html>
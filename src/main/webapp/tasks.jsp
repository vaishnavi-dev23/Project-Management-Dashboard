<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.codtech.model.Task" %>

<%
List<Task> tasks = (List<Task>) request.getAttribute("tasks");
Integer projectId = (Integer) request.getAttribute("projectId");

if (tasks == null || projectId == null) {
response.sendRedirect("viewProjects");
return;
}

String search = request.getParameter("search");
String status = request.getParameter("status");

if (search == null) search = "";
if (status == null) status = "";
%>

\<!DOCTYPE html>

\<html> \<head> \<meta charset="UTF-8"> \<title>Project Tasks\</title> \<link rel="stylesheet" href="css/style.css">

\<style> .tasks-heading {     color: #1e293b;     margin-bottom: 8px; }  .tasks-description {     color: #64748b;     margin-bottom: 25px; }  .tasks-box {     background: white;     padding: 25px;     border-radius: 14px;     margin-top: 25px;     box-shadow: 0 3px 12px rgba(0,0,0,0.05);     overflow-x: auto; }  .task-toolbar {     display: flex;     justify-content: space-between;     align-items: center;     gap: 15px;     flex-wrap: wrap;     margin-bottom: 25px; }  .search-form {     display: flex;     gap: 10px;     flex-wrap: wrap; }  .search-form input, .search-form select {     padding: 11px 13px;     border: 1px solid #cbd5e1;     border-radius: 7px;     font-size: 14px; }  .search-btn {     background: #2563eb;     color: white;     border: none;     padding: 11px 20px;     border-radius: 7px;     cursor: pointer; }  .add-task-btn {     background: #16a34a;     color: white;     padding: 12px 20px;     text-decoration: none;     border-radius: 7px;     font-weight: 600; }  table {     width: 100%;     border-collapse: collapse;     min-width: 750px; }  th {     background: #1e293b;     color: white;     padding: 15px;     text-align: left; }  td {     padding: 15px;     border-bottom: 1px solid #e2e8f0;     color: #334155; }  tr\:hover {     background: #f8fafc; }  .priority, .status {     display: inline-block;     padding: 6px 11px;     border-radius: 20px;     font-size: 12px;     font-weight: 600; }  .priority-low {     background: #dcfce7;     color: #15803d; }  .priority-medium {     background: #fef3c7;     color: #b45309; }  .priority-high {     background: #fee2e2;     color: #dc2626; }  .status-pending {     background: #fef3c7;     color: #b45309; }  .status-progress {     background: #ede9fe;     color: #7c3aed; }  .status-completed {     background: #dcfce7;     color: #15803d; }  .edit-link {     color: #2563eb;     text-decoration: none;     font-weight: 600;     margin-right: 10px; }  .delete-link {     color: #dc2626;     text-decoration: none;     font-weight: 600; }  .empty {     text-align: center;     padding: 30px;     color: #64748b; }  .back-link {     display: inline-block;     margin-top: 25px;     color: #2563eb;     text-decoration: none;     font-weight: 600; }  @media(max-width: 600px) {     .tasks-box {         padding: 15px;     }      .search-form input {         width: 100%;     } } \</style>

\</head>

\<body>

\<header class="header">     \<h2>Project Management System\</h2>     \<a href="dashboard" class="logout">Dashboard\</a> \</header>

\<div class="container">

<h1 class="tasks-heading">Project Tasks</h1>

<p class="tasks-description">
    Manage all tasks for this project.
</p>

<div class="tasks-box">

    <div class="task-toolbar">

        <form action="viewTasks" method="get" class="search-form">

            <input type="hidden" name="projectId"
                value="<%= projectId %>">

            <input type="text" name="search"
                placeholder="Search task by name..."
                value="<%= search %>">

            <select name="status">
                <option value=""
                    <%= "".equals(status) ? "selected" : "" %>>
                    All Status
                </option>

                <option value="Pending"
                    <%= "Pending".equals(status) ? "selected" : "" %>>
                    Pending
                </option>

                <option value="In Progress"
                    <%= "In Progress".equals(status) ? "selected" : "" %>>
                    In Progress
                </option>

                <option value="Completed"
                    <%= "Completed".equals(status) ? "selected" : "" %>>
                    Completed
                </option>
            </select>

            <button type="submit" class="search-btn">
                Search
            </button>

        </form>

        <a href="addTask?projectId=<%= projectId %>"
           class="add-task-btn">
            + Add New Task
        </a>

    </div>

    <table>

        <tr>
            <th>Task Name</th>
            <th>Description</th>
            <th>Priority</th>
            <th>Status</th>
            <th>Due Date</th>
            <th>Action</th>
        </tr>

        <% if (tasks.isEmpty()) { %>

            <tr>
                <td colspan="6" class="empty">
                    No tasks found. Add your first task!
                </td>
            </tr>

        <% } else {
            for (Task t : tasks) {

                String priorityClass = "priority-medium";

                if ("Low".equals(t.getPriority())) {
                    priorityClass = "priority-low";
                } else if ("High".equals(t.getPriority())) {
                    priorityClass = "priority-high";
                }

                String statusClass = "status-pending";

                if ("In Progress".equals(t.getStatus())) {
                    statusClass = "status-progress";
                } else if ("Completed".equals(t.getStatus())) {
                    statusClass = "status-completed";
                }
        %>

            <tr>
                <td><%= t.getTaskName() %></td>

                <td><%= t.getDescription() %></td>

                <td>
                    <span class="priority <%= priorityClass %>">
                        <%= t.getPriority() %>
                    </span>
                </td>

                <td>
                    <span class="status <%= statusClass %>">
                        <%= t.getStatus() %>
                    </span>
                </td>

                <td><%= t.getDueDate() %></td>

                <td>
                    <a class="edit-link"
                       href="editTask?id=<%= t.getTaskId() %>">
                        Edit
                    </a>

                    <a class="delete-link"
                       href="deleteTask?id=<%= t.getTaskId() %>"
                       onclick="return confirm('Are you sure you want to delete this task?');">
                        Delete
                    </a>
                </td>
            </tr>

        <% }
        } %>

    </table>

</div>

<a href="viewProjects" class="back-link">
    ← Back to Projects
</a>


\</div>

\</body>
\</html>

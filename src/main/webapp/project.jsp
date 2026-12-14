<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.codtech.model.Project" %>
<%@ page import="com.codtech.model.User" %>

<%
User user = (User) session.getAttribute("loggedInUser");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

List<Project> projects =
    (List<Project>) request.getAttribute("projects");

String search = request.getParameter("search");
if (search == null) {
    search = "";
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Projects</title>
<link rel="stylesheet" href="css/style.css">

<style>
.projects-heading {
    margin-bottom: 10px;
    color: #1e293b;
}

.projects-description {
    color: #64748b;
    margin-bottom: 25px;
}

.projects-box {
    background: white;
    padding: 25px;
    border-radius: 14px;
    margin-top: 25px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.07);
}

.project-toolbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    flex-wrap: wrap;
    margin-bottom: 25px;
}

.search-form {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

.search-form input {
    padding: 11px 14px;
    width: 260px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    outline: none;
}

.search-form input:focus {
    border-color: #2563eb;
}

.search-btn, .add-btn {
    padding: 11px 18px;
    border: none;
    border-radius: 7px;
    color: white;
    text-decoration: none;
    cursor: pointer;
    font-size: 14px;
}

.search-btn {
    background: #2563eb;
}

.add-btn {
    background: #16a34a;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 15px;
    text-align: left;
    border-bottom: 1px solid #e2e8f0;
    font-size: 14px;
}

th {
    background: #f1f5f9;
    color: #334155;
}

tr:hover {
    background: #f8fafc;
}

.status {
    background: #fef3c7;
    color: #92400e;
    padding: 6px 10px;
    border-radius: 15px;
    font-size: 12px;
}

.action-links {
    white-space: nowrap;
}

.action-links a {
    text-decoration: none;
    margin-right: 8px;
    font-weight: 600;
}

.edit-link {
    color: #2563eb;
}

.tasks-link {
    color: #7c3aed;
}

.delete-link {
    color: #dc2626;
}

.empty {
    text-align: center;
    padding: 30px;
    color: #64748b;
}

.dashboard-link {
    background: #475569;
    color: white;
    padding: 10px 18px;
    border-radius: 6px;
    text-decoration: none;
}

@media (max-width: 768px) {
    .projects-box {
        overflow-x: auto;
    }

    table {
        min-width: 850px;
    }
}
</style>
</head>

<body>

<header class="header">
    <h2>Project Management System</h2>
    <a href="dashboard" class="dashboard-link">Dashboard</a>
</header>

<div class="container">

    <h1 class="projects-heading">My Projects</h1>

    <p class="projects-description">
        Manage all your projects in one place.
    </p>

    <div class="projects-box">

        <div class="project-toolbar">

            <form action="viewProjects" method="get" class="search-form">
                <input type="text" name="search"
                    placeholder="Search project by name..."
                    value="<%= search %>">

                <button type="submit" class="search-btn">
                    Search
                </button>
            </form>

            <a href="add-project.jsp" class="add-btn">
                + Add New Project
            </a>

        </div>

   <table>

    <tr>
        <th>Project Name</th>
        <th>Description</th>
        <th>Start Date</th>
        <th>End Date</th>
        <th>Status</th>
        <th>Action</th>
    </tr>

    <% if (projects != null && !projects.isEmpty()) {
        for (Project p : projects) { %>

        <tr>
            <td><%= p.getProjectName() %></td>
            <td><%= p.getDescription() %></td>
            <td><%= p.getStartDate() %></td>
            <td><%= p.getEndDate() %></td>

            <td>
                <span class="status">
                    <%= p.getStatus() %>
                </span>
            </td>

            <td class="action-links">
                <a class="edit-link"
                   href="editProject?id=<%= p.getProjectId() %>">Edit</a>

                <a class="tasks-link"
                   href="viewTasks?projectId=<%= p.getProjectId() %>">View Tasks</a>

                <a class="delete-link"
                   href="deleteProject?id=<%= p.getProjectId() %>"
                   onclick="return confirm('Are you sure you want to delete this project?');">Delete</a>
            </td>
        </tr>

    <%  }
    } else { %>

        <tr>
            <td colspan="6" class="empty">
                No projects found. Create your first project!
            </td>
        </tr>

    <% } %>

</table>     
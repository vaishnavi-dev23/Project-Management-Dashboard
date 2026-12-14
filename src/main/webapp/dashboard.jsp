<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.codtech.model.User" %>

<%
User user = (User) session.getAttribute("loggedInUser");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Project Management Dashboard</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<header class="header">
    <h2>Project Management System</h2>
    <a href="logout" class="logout">Logout</a>
</header>

<div class="container">

    <div class="welcome">
        <h1>Welcome, <%= user.getFullName() %>!</h1>
        <p>Here's your project management overview.</p>
    </div>

    <h2 class="section-title">Dashboard Overview</h2>

    <div class="cards">

        <div class="card project-card">
            <h3>Total Projects</h3>
            <p><%= request.getAttribute("totalProjects") %></p>
            <span>Manage your projects</span>
        </div>

        <div class="card pending-card">
            <h3>Pending Tasks</h3>
            <p><%= request.getAttribute("pendingTasks") %></p>
            <span>Tasks waiting to start</span>
        </div>

        <div class="card progress-card">
            <h3>In Progress</h3>
            <p><%= request.getAttribute("inProgressTasks") %></p>
            <span>Currently working tasks</span>
        </div>

        <div class="card completed-card">
            <h3>Completed Tasks</h3>
            <p><%= request.getAttribute("completedTasks") %></p>
            <span>Successfully completed</span>
        </div>

    </div>

    <div class="quick-actions">
        <h2>Quick Actions</h2>

        <a href="viewProjects" class="project-btn">
            My Projects
        </a>

        <a href="add-project.jsp" class="add-btn">
            + Add New Project
        </a>
    </div>

</div>

</body>
</html>
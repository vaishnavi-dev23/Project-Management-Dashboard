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

\<!DOCTYPE html>

\<html> \<head> \<meta charset="UTF-8"> \<title>Add New Project\</title> \<link rel="stylesheet" href="css/style.css">

\<style> .form-box {     background: white;     max-width: 650px;     margin: 35px auto;     padding: 35px;     border-radius: 16px;     box-shadow: 0 5px 20px rgba(0,0,0,0.07); }  .form-box h2 {     color: #1e293b;     font-size: 25px;     margin-bottom: 8px; }  .form-description {     color: #64748b;     margin-bottom: 28px;     font-size: 14px; }  .form-group {     margin-bottom: 22px; }  .form-group label {     display: block;     margin-bottom: 9px;     font-weight: 600;     color: #334155; }  .form-group input, .form-group textarea, .form-group select {     width: 100%;     padding: 13px;     border: 1px solid #cbd5e1;     border-radius: 8px;     font-size: 14px;     outline: none;     background: #fff; }  .form-group input\:focus, .form-group textarea\:focus, .form-group select\:focus {     border-color: #2563eb;     box-shadow: 0 0 0 3px rgba(37,99,235,0.1); }  .form-group textarea {     height: 110px;     resize: vertical; }  .submit-btn {     background: #2563eb;     color: white;     border: none;     padding: 13px 25px;     border-radius: 8px;     cursor: pointer;     font-size: 15px;     font-weight: 600;     transition: 0.3s; }  .submit-btn\:hover {     background: #1d4ed8;     transform: translateY(-2px); }  .back-link {     display: inline-block;     margin-top: 22px;     color: #2563eb;     text-decoration: none;     font-weight: 600; }  .error {     color: #dc2626;     background: #fee2e2;     padding: 12px;     border-radius: 7px;     margin-bottom: 20px;     font-size: 14px; }  .dashboard-link {     background: #475569;     color: white;     padding: 10px 18px;     border-radius: 6px;     text-decoration: none; }  @media (max-width: 600px) {     .form-box {         margin: 20px 10px;         padding: 22px;     } } \</style>

\</head>

\<body>

\<header class="header">
&#x20;   \<h2>Project Management System\</h2>
&#x20;   \<a href="dashboard" class="dashboard-link">Dashboard\</a>
\</header>

\<div class="container">

```
<div class="form-box">

    <h2>Create New Project</h2>

    <p class="form-description">
        Enter your project details to get started.
    </p>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <p class="error">Please enter valid project details.</p>
    <% } else if ("failed".equals(request.getParameter("error"))) { %>
        <p class="error">Unable to create project. Please try again.</p>
    <% } %>

    <form action="addProject" method="post">

        <div class="form-group">
            <label>Project Name</label>
            <input type="text" name="projectName"
                placeholder="Enter project name" required>
        </div>

        <div class="form-group">
            <label>Description</label>
            <textarea name="description"
                placeholder="Describe your project"></textarea>
        </div>

        <div class="form-group">
            <label>Start Date</label>
            <input type="date" name="startDate" required>
        </div>

        <div class="form-group">
            <label>End Date</label>
            <input type="date" name="endDate" required>
        </div>

        <div class="form-group">
            <label>Project Status</label>
            <select name="status" required>
                <option value="Pending">Pending</option>
                <option value="In Progress">In Progress</option>
                <option value="Completed">Completed</option>
            </select>
        </div>

        <button type="submit" class="submit-btn">
            Create Project
        </button>

    </form>

    <a href="dashboard" class="back-link">
        ← Back to Dashboard
    </a>

</div>
```

\</div>

\</body>
\</html>

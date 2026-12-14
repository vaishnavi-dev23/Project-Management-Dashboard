<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register | Project Management Dashboard</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    min-height: 100vh;
    background: linear-gradient(135deg, #1e293b, #2563eb);
    display: flex;
    justify-content: center;
    align-items: center;
}

.auth-container {
    background: white;
    width: 420px;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    color: #1e293b;
    font-size: 28px;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #64748b;
    margin-bottom: 25px;
}

label {
    display: block;
    color: #334155;
    font-weight: bold;
    margin-bottom: 8px;
}

input {
    width: 100%;
    padding: 13px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    margin-bottom: 20px;
    font-size: 15px;
    outline: none;
}

input:focus {
    border-color: #2563eb;
}

.password-box {
    position: relative;
}

.password-box input {
    padding-right: 50px;
}

.toggle-btn {
    position: absolute;
    right: 10px;
    top: 8px;
    border: none;
    background: transparent;
    cursor: pointer;
    font-size: 18px;
}

.register-btn {
    width: 100%;
    padding: 14px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.register-btn:hover {
    background: #1d4ed8;
}

.bottom-text {
    text-align: center;
    margin-top: 25px;
    color: #64748b;
}

.bottom-text a {
    color: #2563eb;
    text-decoration: none;
    font-weight: bold;
}

.bottom-text a:hover {
    text-decoration: underline;
}

.error {
    background: #fee2e2;
    color: #b91c1c;
    padding: 10px;
    border-radius: 6px;
    margin-bottom: 20px;
    text-align: center;
}

@media (max-width: 480px) {
    .auth-container {
        width: 90%;
        padding: 30px 22px;
    }
}
</style>
</head>

<body>

<div class="auth-container">

    <h2>Create Account</h2>
    <p class="subtitle">Register to manage your projects</p>

    <%
        String error = (String) request.getAttribute("error");

        if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <%
        }
    %>

    <form action="register" method="post">

        <label>Full Name</label>
        <input type="text" name="fullName"
               placeholder="Enter your full name" required>

        <label>Email Address</label>
        <input type="email" name="email"
               placeholder="Enter your email" required>

        <label>Password</label>

        <div class="password-box">
            <input type="password" name="password"
                   id="password" placeholder="Minimum 8 characters" required>

            <button type="button" class="toggle-btn"
                    onclick="togglePassword()" id="toggleBtn">👁</button>
        </div>

        <button type="submit" class="register-btn">
           
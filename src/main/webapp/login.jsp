<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | Project Management Dashboard</title>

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
    width: 400px;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

.auth-container h2 {
    text-align: center;
    color: #1e293b;
    font-size: 28px;
    margin-bottom: 10px;
}

.auth-container > p {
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

.login-btn {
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

.login-btn:hover {
    background: #1d4ed8;
}

.auth-container .bottom-text {
    text-align: center;
    margin-top: 25px;
    margin-bottom: 0;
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
    color: #b91c1c !important;
    padding: 10px;
    border-radius: 6px;
    margin-bottom: 20px;
    text-align: center;
}

.success {
    background: #dcfce7;
    color: #15803d !important;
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

    <h2>Welcome Back!</h2>
    <p>Login to manage your projects</p>

    <%
        String error = (String) request.getAttribute("error");
        String success = request.getParameter("success");

        if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <%
        }

        if ("registered".equals(success)) {
    %>
        <p class="success">Registration successful! Please login.</p>
    <%
        }
    %>

    <form action="login" method="post">

        <label>Email Address</label>
        <input type="email" name="email"
               placeholder="Enter your email" required>

        <label>Password</label>

        <div class="password-box">
            <input type="password" name="password"
                   id="password" placeholder="Enter your password" required>

            <button type="button" class="toggle-btn"
                    onclick="togglePassword()" id="toggleBtn">👁</button>
        </div>

        <button type="submit" class="login-btn">Login</button>

    </form>

    <p class="bottom-text">
        Don't have an account?
        <a href="register.jsp">Register here</a>
    </p>

</div>

<script>
function togglePassword() {

    var password = document.getElementById("password");
    var btn = document.getElementById("toggleBtn");

    if (password.type === "password") {
        password.type = "text";
        btn.innerHTML = "🙈";
    } else {
        password.type = "password";
        btn.innerHTML = "👁";
    }
}
</script>

</body>
</html>
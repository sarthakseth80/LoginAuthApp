<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .card { background: #fff; padding: 32px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); width: 320px; }
        h2 { text-align: center; color: #333; margin-top: 0; }
        label { display: block; margin-top: 14px; font-size: 14px; color: #555; }
        input[type=email], input[type=password] { width: 100%; padding: 8px; margin-top: 4px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        button { width: 100%; margin-top: 20px; padding: 10px; background: #2563eb; color: #fff; border: none; border-radius: 4px; cursor: pointer; font-size: 15px; }
        button:hover { background: #1d4ed8; }
        .msg-error { background: #fdecea; color: #b91c1c; padding: 8px; border-radius: 4px; font-size: 13px; margin-top: 14px; }
        .msg-success { background: #ecfdf3; color: #067647; padding: 8px; border-radius: 4px; font-size: 13px; margin-top: 14px; }
        .footer-link { text-align: center; margin-top: 16px; font-size: 13px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Login</h2>

    <% if (request.getAttribute("error") != null) { %>
        <div class="msg-error"><%= request.getAttribute("error") %></div>
    <% } %>

    <% if (request.getAttribute("message") != null) { %>
        <div class="msg-success"><%= request.getAttribute("message") %></div>
    <% } %>

    <% if ("true".equals(request.getParameter("sessionExpired"))) { %>
        <div class="msg-error">Please log in to continue.</div>
    <% } %>

    <% if ("true".equals(request.getParameter("loggedOut"))) { %>
        <div class="msg-success">You have been logged out.</div>
    <% } %>

    <form action="login" method="post">
        <label for="email">Email</label>
        <input type="email" id="email" name="email" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" required>

        <button type="submit">Log In</button>
    </form>

    <div class="footer-link">
        Don't have an account? <a href="register">Register here</a>
    </div>
</div>
</body>
</html>

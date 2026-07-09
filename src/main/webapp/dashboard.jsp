<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6f8; margin: 0; }
        .navbar { background: #1e293b; color: #fff; padding: 16px 32px; display: flex; justify-content: space-between; align-items: center; }
        .navbar a { color: #fff; text-decoration: none; background: #dc2626; padding: 8px 14px; border-radius: 4px; font-size: 14px; }
        .content { padding: 40px; }
        .card { background: #fff; padding: 24px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); max-width: 500px; }
    </style>
</head>
<body>
<div class="navbar">
    <span>Login Auth Demo</span>
    <a href="logout">Logout</a>
</div>

<div class="content">
    <div class="card">
        <h2>Welcome, ${sessionScope.userName}!</h2>
        <p>You are logged in as <strong>${sessionScope.userEmail}</strong>.</p>
        <p>This page is protected by <code>AuthenticationFilter</code> - it can only
           be reached with a valid session, and the filter redirects anyone
           without one back to the login page.</p>
    </div>
</div>
</body>
</html>

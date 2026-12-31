<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String savedAdmin = "";
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("lastAdmin".equals(c.getName())) {
                savedAdmin = c.getValue();
                break;
            }
        }
    }
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Login - ASTU Campus Complaint Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <main class="container">
        <h1>Admin Login</h1>

        <% if (error != null) { %>
            <p class="error-msg"><%= error %></p>
        <% } %>

        <form class="auth-form" action="<%= request.getContextPath() %>/admin/login" method="post">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" value="<%= savedAdmin %>" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>

            <button type="submit" class="btn">Log In</button>
        </form>
    </main>
</body>
</html>
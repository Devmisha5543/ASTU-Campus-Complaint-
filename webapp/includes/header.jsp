<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String ctx = request.getContextPath();
    javax.servlet.http.HttpSession currentSession = request.getSession(false);
    boolean isAdminLoggedIn = (currentSession != null && currentSession.getAttribute("adminId") != null);
%>
<header class="site-header">
    <nav class="navbar container">
        <a class="brand" href="<%= ctx %>/">ASTU Campus Complaint Tracker</a>
        <ul class="nav-links">
            <li><a href="<%= ctx %>/">Home</a></li>
            <li><a href="<%= ctx %>/add-complaint">Submit Complaint</a></li>
            <li><a href="<%= ctx %>/track">Track Complaint</a></li>
            <% if (isAdminLoggedIn) { %>
                <li><a href="<%= ctx %>/admin/complaints">Manage Complaints</a></li>
                <li><a href="<%= ctx %>/admin/logout">Log Out</a></li>
            <% } else { %>
                <li><a href="<%= ctx %>/admin/login">Admin Login</a></li>
            <% } %>
        </ul>
    </nav>
</header>

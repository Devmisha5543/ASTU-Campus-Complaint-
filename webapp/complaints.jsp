<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.astu.complaint.model.Complaint" %>
<%!
    private String escapeHtml(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>
<%
    @SuppressWarnings("unchecked")
    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
    String adminUsername = (String) session.getAttribute("adminUsername");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Complaints - ASTU Campus Complaint Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="/includes/header.jsp" />

    <main class="container">
        <div class="page-header">
            <div>
                <h1>Campus Complaints</h1>
                <% if (adminUsername != null) { %>
                    <p>Logged in as <strong><%= escapeHtml(adminUsername) %></strong></p>
                <% } %>
            </div>
            <div class="header-actions">
                <a class="btn" href="<%= request.getContextPath() %>/add-complaint">+ Submit Complaint</a>
                <a class="btn btn-secondary" href="<%= request.getContextPath() %>/admin/logout">Log Out</a>
            </div>
        </div>

        <% if (complaints == null || complaints.isEmpty()) { %>
            <p class="empty-msg">No complaints have been submitted yet.</p>
        <% } else { %>
            <table class="complaints-table">
                <thead>
                    <tr>
                        <th>Tracking Code</th>
                        <th>Title</th>
                        <th>Category</th>
                        <th>Status</th>
                        <th>Created At</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Complaint c : complaints) { %>
                        <tr>
                            <td><%= escapeHtml(c.getTrackingCode()) %></td>
                            <td><%= escapeHtml(c.getTitle()) %></td>
                            <td><%= escapeHtml(c.getCategory()) %></td>
                            <td><%= escapeHtml(c.getStatus()) %></td>
                            <td><%= c.getCreatedAt() == null ? "" : escapeHtml(c.getCreatedAt().toString()) %></td>
                            <td class="actions-cell">
                                <a class="btn btn-small"
                                   href="<%= request.getContextPath() %>/admin/edit-complaint?id=<%= c.getId() %>">
                                    Edit
                                </a>
                                <form action="<%= request.getContextPath() %>/admin/delete-complaint"
                                      method="post"
                                      style="display:inline;"
                                      onsubmit="return confirm('Delete this complaint?');">
                                    <input type="hidden" name="id" value="<%= c.getId() %>">
                                    <button type="submit" class="btn btn-small btn-danger">Delete</button>
                                </form>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } %>
    </main>

    <jsp:include page="/includes/footer.jsp" />
</body>
</html>

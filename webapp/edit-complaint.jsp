<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
    Complaint complaint = (Complaint) request.getAttribute("complaint");
    String error = (String) request.getAttribute("error");

    String[] categories = {
        "Dormitory",
        "Classroom & Lab",
        "Cafeteria",
        "Internet / Wi-Fi",
        "Electricity & Water",
        "Security",
        "Other"
    };
    String[] statuses = { "Pending", "In Progress", "Resolved" };
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Complaint - ASTU Campus Complaint Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="/includes/header.jsp" />

    <main class="container">
        <h1>Edit Complaint</h1>

        <% if (error != null) { %>
            <p class="error-msg"><%= escapeHtml(error) %></p>
        <% } %>

        <% if (complaint == null) { %>
            <p class="error-msg">Complaint not found.</p>
            <a class="btn" href="<%= request.getContextPath() %>/admin/complaints">Back to Complaints</a>
        <% } else { %>
            <form class="complaint-form" action="<%= request.getContextPath() %>/admin/edit-complaint" method="post">
                <input type="hidden" name="id" value="<%= complaint.getId() %>">
                <input type="hidden" name="trackingCode" value="<%= escapeHtml(complaint.getTrackingCode()) %>">

                <div class="form-group">
                    <label>Tracking Code</label>
                    <input type="text" value="<%= escapeHtml(complaint.getTrackingCode()) %>" readonly>
                </div>

                <div class="form-group">
                    <label for="title">Complaint Title</label>
                    <input type="text" id="title" name="title" maxlength="150"
                           value="<%= escapeHtml(complaint.getTitle()) %>" required>
                </div>

                <div class="form-group">
                    <label for="category">Category</label>
                    <select id="category" name="category" required>
                        <% for (String cat : categories) { %>
                            <option value="<%= escapeHtml(cat) %>"
                                    <%= cat.equals(complaint.getCategory()) ? "selected" : "" %>>
                                <%= escapeHtml(cat) %>
                            </option>
                        <% } %>
                    </select>
                </div>

                <div class="form-group">
                    <label for="status">Status</label>
                    <select id="status" name="status" required>
                        <% for (String st : statuses) { %>
                            <option value="<%= escapeHtml(st) %>"
                                    <%= st.equals(complaint.getStatus()) ? "selected" : "" %>>
                                <%= escapeHtml(st) %>
                            </option>
                        <% } %>
                    </select>
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" rows="5" required><%= escapeHtml(complaint.getDescription()) %></textarea>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn">Save Changes</button>
                    <a class="btn btn-secondary" href="<%= request.getContextPath() %>/admin/complaints">Cancel</a>
                </div>
            </form>
        <% } %>
    </main>

    <jsp:include page="/includes/footer.jsp" />
</body>
</html>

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
    String searchedCode = request.getAttribute("searchedCode") == null
        ? ""
        : (String) request.getAttribute("searchedCode");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Track Complaint - ASTU Campus Complaint Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="/includes/header.jsp" />

    <main class="container">
        <h1>Track Your Complaint</h1>
        <p>Enter the tracking code you received when submitting your complaint.</p>

        <form class="complaint-form" action="<%= request.getContextPath() %>/track" method="get">
            <div class="form-group">
                <label for="code">Tracking Code</label>
                <input type="text" id="code" name="code" maxlength="20"
                       placeholder="e.g., ASTU-1A2B3C4D"
                       value="<%= escapeHtml(searchedCode) %>" required>
            </div>

            <button type="submit" class="btn">Track Complaint</button>
        </form>

        <% if (error != null) { %>
            <p class="error-msg"><%= escapeHtml(error) %></p>
        <% } %>

        <% if (complaint != null) { %>
            <div class="success-msg">
                <h2>Complaint Status</h2>
                <p><strong>Tracking Code:</strong> <%= escapeHtml(complaint.getTrackingCode()) %></p>
                <p><strong>Title:</strong> <%= escapeHtml(complaint.getTitle()) %></p>
                <p><strong>Category:</strong> <%= escapeHtml(complaint.getCategory()) %></p>
                <p><strong>Status:</strong> <%= escapeHtml(complaint.getStatus()) %></p>
                <p><strong>Submitted At:</strong> <%= complaint.getCreatedAt() == null ? "" : escapeHtml(complaint.getCreatedAt().toString()) %></p>
            </div>
        <% } %>
    </main>

    <jsp:include page="/includes/footer.jsp" />
</body>
</html>

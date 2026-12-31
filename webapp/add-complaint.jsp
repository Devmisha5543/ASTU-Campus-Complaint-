<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
    String error = (String) request.getAttribute("error");
    String trackingCode = request.getParameter("code");
    String titleValue = request.getAttribute("title") == null ? "" : (String) request.getAttribute("title");
    String categoryValue = request.getAttribute("category") == null ? "" : (String) request.getAttribute("category");
    String descriptionValue = request.getAttribute("description") == null ? "" : (String) request.getAttribute("description");

    String[] categories = {
        "Dormitory",
        "Classroom & Lab",
        "Cafeteria",
        "Internet / Wi-Fi",
        "Electricity & Water",
        "Security",
        "Other"
    };
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Submit Complaint - ASTU Campus Complaint Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="/includes/header.jsp" />

    <main class="container">
        <h1>Submit a Campus Complaint</h1>

        <% if (trackingCode != null && !trackingCode.trim().isEmpty()) { %>
            <div class="success-msg">
                <p>Your complaint has been submitted successfully.</p>
                <p>Save your tracking code: <strong><%= escapeHtml(trackingCode.trim()) %></strong></p>
                <p>
                    <a href="<%= request.getContextPath() %>/track?code=<%= escapeHtml(trackingCode.trim()) %>">
                        Track this complaint
                    </a>
                </p>
            </div>
        <% } %>

        <% if (error != null) { %>
            <p class="error-msg"><%= escapeHtml(error) %></p>
        <% } %>

        <form class="complaint-form" action="<%= request.getContextPath() %>/add-complaint" method="post">
            <div class="form-group">
                <label for="title">Complaint Title</label>
                <input type="text" id="title" name="title" maxlength="150"
                       value="<%= escapeHtml(titleValue) %>" required>
            </div>

            <div class="form-group">
                <label for="category">Category</label>
                <select id="category" name="category" required>
                    <option value="">-- Select a category --</option>
                    <% for (String cat : categories) { %>
                        <option value="<%= escapeHtml(cat) %>"
                                <%= cat.equals(categoryValue) ? "selected" : "" %>>
                            <%= escapeHtml(cat) %>
                        </option>
                    <% } %>
                </select>
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description" rows="5" required><%= escapeHtml(descriptionValue) %></textarea>
            </div>

            <button type="submit" class="btn">Submit Complaint</button>
        </form>
    </main>

    <jsp:include page="/includes/footer.jsp" />
</body>
</html>

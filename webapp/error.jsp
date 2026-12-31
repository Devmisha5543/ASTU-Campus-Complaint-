<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%
    Integer statusCode = (Integer) request.getAttribute("javax.servlet.error.status_code");
    if (statusCode == null) {
        statusCode = 500;
    }

    String heading;
    String message;
    if (statusCode == 404) {
        heading = "404 - Page Not Found";
        message = "The page you are looking for does not exist or may have been moved.";
    } else {
        heading = statusCode + " - Something Went Wrong";
        message = "An unexpected server error occurred. Please try again later.";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><%= heading %> - ASTU Campus Complaint Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
    <jsp:include page="/includes/header.jsp" />

    <main class="container">
        <div class="error-page">
            <h1><%= heading %></h1>
            <p><%= message %></p>
            <div class="form-actions">
                <a class="btn" href="<%= request.getContextPath() %>/">Back to Home</a>
                <a class="btn btn-secondary" href="<%= request.getContextPath() %>/add-complaint">Submit a Complaint</a>
            </div>
        </div>
    </main>

    <jsp:include page="/includes/footer.jsp" />
</body>
</html>

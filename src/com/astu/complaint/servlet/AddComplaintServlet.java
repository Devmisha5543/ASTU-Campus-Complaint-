package com.astu.complaint.servlet;

import com.astu.complaint.config.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/add-complaint")
public class AddComplaintServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/add-complaint.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String title = request.getParameter("title");
        String category = request.getParameter("category");
        String description = request.getParameter("description");

        if (isBlank(title) || isBlank(category) || isBlank(description)) {
            request.setAttribute("error", "Title, category, and description are all required.");
            request.setAttribute("title", title == null ? "" : title.trim());
            request.setAttribute("category", category == null ? "" : category.trim());
            request.setAttribute("description", description == null ? "" : description.trim());
            request.getRequestDispatcher("/add-complaint.jsp").forward(request, response);
            return;
        }

        String trackingCode = generateTrackingCode();
        String sql = "INSERT INTO complaints (tracking_code, title, category, description, status) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, trackingCode);
            stmt.setString(2, title.trim());
            stmt.setString(3, category.trim());
            stmt.setString(4, description.trim());
            stmt.setString(5, "Pending");
            stmt.executeUpdate();

            response.sendRedirect(request.getContextPath() + "/add-complaint?code=" + trackingCode);
        } catch (SQLException e) {
            throw new ServletException("Database error while saving complaint.", e);
        }
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    private String generateTrackingCode() {
        String randomPart = UUID.randomUUID().toString().replace("-", "").substring(0, 8).toUpperCase();
        return "ASTU-" + randomPart;
    }
}

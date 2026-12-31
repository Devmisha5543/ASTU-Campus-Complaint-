package com.astu.complaint.servlet;

import com.astu.complaint.config.DBConnection;
import com.astu.complaint.model.Complaint;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/edit-complaint")
public class EditComplaintServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer id = parseId(request.getParameter("id"));
        if (id == null) {
            response.sendRedirect(request.getContextPath() + "/admin/complaints");
            return;
        }

        String sql = "SELECT id, tracking_code, title, category, description, status, created_at "
                   + "FROM complaints WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Complaint complaint = new Complaint();
                    complaint.setId(rs.getInt("id"));
                    complaint.setTrackingCode(rs.getString("tracking_code"));
                    complaint.setTitle(rs.getString("title"));
                    complaint.setCategory(rs.getString("category"));
                    complaint.setDescription(rs.getString("description"));
                    complaint.setStatus(rs.getString("status"));
                    complaint.setCreatedAt(rs.getTimestamp("created_at"));

                    request.setAttribute("complaint", complaint);
                    request.getRequestDispatcher("/edit-complaint.jsp").forward(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/admin/complaints");
                }
            }
        } catch (SQLException e) {
            throw new ServletException("Database error while fetching complaint for edit.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        Integer id = parseId(request.getParameter("id"));
        if (id == null) {
            response.sendRedirect(request.getContextPath() + "/admin/complaints");
            return;
        }

        String trackingCode = request.getParameter("trackingCode");
        String title = request.getParameter("title");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String status = request.getParameter("status");

        if (isBlank(title) || isBlank(category) || isBlank(description) || !isValidStatus(status)) {
            Complaint complaint = new Complaint();
            complaint.setId(id);
            complaint.setTrackingCode(trackingCode == null ? "" : trackingCode.trim());
            complaint.setTitle(title == null ? "" : title.trim());
            complaint.setCategory(category == null ? "" : category.trim());
            complaint.setDescription(description == null ? "" : description.trim());
            complaint.setStatus(status == null ? "Pending" : status.trim());

            request.setAttribute("error", "All fields are required and status must be valid.");
            request.setAttribute("complaint", complaint);
            request.getRequestDispatcher("/edit-complaint.jsp").forward(request, response);
            return;
        }

        String sql = "UPDATE complaints SET title = ?, category = ?, description = ?, status = ? WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, title.trim());
            stmt.setString(2, category.trim());
            stmt.setString(3, description.trim());
            stmt.setString(4, status.trim());
            stmt.setInt(5, id);
            stmt.executeUpdate();

            response.sendRedirect(request.getContextPath() + "/admin/complaints");
        } catch (SQLException e) {
            throw new ServletException("Database error while updating complaint.", e);
        }
    }

    private Integer parseId(String idParam) {
        if (isBlank(idParam)) {
            return null;
        }
        try {
            int parsed = Integer.parseInt(idParam.trim());
            return parsed > 0 ? parsed : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    private boolean isValidStatus(String status) {
        if (status == null) {
            return false;
        }
        String trimmed = status.trim();
        return "Pending".equals(trimmed)
            || "In Progress".equals(trimmed)
            || "Resolved".equals(trimmed);
    }
}

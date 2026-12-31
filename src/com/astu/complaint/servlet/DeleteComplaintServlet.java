package com.astu.complaint.servlet;

import com.astu.complaint.config.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/delete-complaint")
public class DeleteComplaintServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Integer id = parseId(request.getParameter("id"));
        if (id != null) {
            String sql = "DELETE FROM complaints WHERE id = ?";

            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(sql)) {

                stmt.setInt(1, id);
                stmt.executeUpdate();
            } catch (SQLException e) {
                throw new ServletException("Database error while deleting complaint.", e);
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/complaints");
    }

    private Integer parseId(String idParam) {
        if (idParam == null || idParam.trim().isEmpty()) {
            return null;
        }
        try {
            int parsed = Integer.parseInt(idParam.trim());
            return parsed > 0 ? parsed : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }
}

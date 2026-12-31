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

@WebServlet("/track")
public class TrackComplaintServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String codeParam = request.getParameter("code");

        if (codeParam != null && !codeParam.trim().isEmpty()) {
            String trackingCode = codeParam.trim().toUpperCase();
            request.setAttribute("searchedCode", trackingCode);

            String sql = "SELECT tracking_code, title, category, status, created_at "
                       + "FROM complaints WHERE UPPER(tracking_code) = ?";

            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(sql)) {

                stmt.setString(1, trackingCode);

                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        Complaint complaint = new Complaint();
                        complaint.setTrackingCode(rs.getString("tracking_code"));
                        complaint.setTitle(rs.getString("title"));
                        complaint.setCategory(rs.getString("category"));
                        complaint.setStatus(rs.getString("status"));
                        complaint.setCreatedAt(rs.getTimestamp("created_at"));
                        request.setAttribute("complaint", complaint);
                    } else {
                        request.setAttribute("error", "No complaint found with tracking code: " + trackingCode);
                    }
                }
            } catch (SQLException e) {
                throw new ServletException("Database error while tracking complaint.", e);
            }
        }

        request.getRequestDispatcher("/track.jsp").forward(request, response);
    }
}

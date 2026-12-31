package com.astu.complaint.servlet;

import com.astu.complaint.config.DBConnection;
import com.astu.complaint.model.Complaint;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/complaints")
public class ViewComplaintsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        List<Complaint> complaints = new ArrayList<>();
        String sql = "SELECT id, tracking_code, title, category, description, status, created_at "
                   + "FROM complaints ORDER BY created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Complaint complaint = new Complaint();
                complaint.setId(rs.getInt("id"));
                complaint.setTrackingCode(rs.getString("tracking_code"));
                complaint.setTitle(rs.getString("title"));
                complaint.setCategory(rs.getString("category"));
                complaint.setDescription(rs.getString("description"));
                complaint.setStatus(rs.getString("status"));
                complaint.setCreatedAt(rs.getTimestamp("created_at"));
                complaints.add(complaint);
            }
        } catch (SQLException e) {
            throw new ServletException("Database error while loading complaints.", e);
        }

        request.setAttribute("complaints", complaints);
        request.getRequestDispatcher("/complaints.jsp").forward(request, response);
    }
}

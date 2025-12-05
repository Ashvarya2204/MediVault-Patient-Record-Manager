package Controller;

import db.DBConnector;
import java.io.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.http.*;

/**
 * SaveNote:
 * - Accepts fileId and note
 * - Updates uploaded_files.report_notes
 * - Returns plain text message (use AJAX on client if desired)
 */
public class SaveNote extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fid = request.getParameter("fileId");
        String note = request.getParameter("note");

        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        if (fid == null || note == null) {
            response.getWriter().write("Invalid parameters.");
            return;
        }

        try {
            int fileId = Integer.parseInt(fid);
            try (Connection con = DBConnector.getConnection()) {
                String query = "UPDATE uploaded_files SET report_notes = ? WHERE id = ?";
                PreparedStatement ps = con.prepareStatement(query);
                ps.setString(1, note);
                ps.setInt(2, fileId);
                int updated = ps.executeUpdate();
                ps.close();
                if (updated > 0) response.getWriter().write("Note saved successfully!");
                else response.getWriter().write("Failed to save note.");
            }
        } catch (NumberFormatException nfe) {
            response.getWriter().write("Invalid file id.");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Error saving note.");
        }
    }
}

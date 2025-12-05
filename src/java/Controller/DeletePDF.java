package Controller;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import db.DBConnector;

/**
 * ✅ DeletePDF Servlet
 * - Deletes a report file from database (and optionally server folder)
 * - Only allows the logged-in doctor to delete their own uploaded reports
 * - Uses SweetAlert popups for feedback
 */
public class DeletePDF extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set response type
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Get fileName from request
        String fileName = request.getParameter("fileName");

        // Get logged-in doctor's email from session
        HttpSession session = request.getSession(false);
        String doctorEmail = (session != null) ? (String) session.getAttribute("doctorEmail") : null;

        // ✅ Validation checks
        if (fileName == null || fileName.trim().isEmpty() || doctorEmail == null) {
            out.println("<script src='https://cdn.jsdelivr.net/npm/sweetalert2@11'></script>");
            out.println("<script>");
            out.println("Swal.fire({ icon: 'error', title: 'Invalid Request', text: 'Please try again.' })"
                      + ".then(() => { window.location='upload.jsp'; });");
            out.println("</script>");
            return;
        }

        try (Connection conn = DBConnector.getConnection()) {

            // ✅ Step 1: Delete from database
            String query = "DELETE FROM uploaded_files WHERE file_name = ? AND uploaded_by = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, fileName);
            ps.setString(2, doctorEmail);

            int rowsDeleted = ps.executeUpdate();
            ps.close();

            // ✅ Step 2: (Optional) Delete from uploads folder
            String uploadPath = getServletContext().getRealPath("") + "uploads" 
                    + File.separator + doctorEmail + File.separator + fileName;
            File file = new File(uploadPath);
            if (file.exists()) {
                file.delete(); // safe delete
            }

            // ✅ Step 3: Show popup messages
            if (rowsDeleted > 0) {
                out.println("<script src='https://cdn.jsdelivr.net/npm/sweetalert2@11'></script>");
                out.println("<script>");
                out.println("Swal.fire({ icon: 'success', title: 'Deleted!', text: 'Report deleted successfully.' })"
                          + ".then(() => { window.location='upload.jsp'; });");
                out.println("</script>");
            } else {
                out.println("<script src='https://cdn.jsdelivr.net/npm/sweetalert2@11'></script>");
                out.println("<script>");
                out.println("Swal.fire({ icon: 'warning', title: 'File Not Found', text: 'No matching file found or unauthorized action.' })"
                          + ".then(() => { window.location='upload.jsp'; });");
                out.println("</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<script src='https://cdn.jsdelivr.net/npm/sweetalert2@11'></script>");
            out.println("<script>");
            out.println("Swal.fire({ icon: 'error', title: 'Error', text: 'Failed to delete file: " 
                        + e.getMessage().replace("'", "") + "' })"
                      + ".then(() => { window.location='upload.jsp'; });");
            out.println("</script>");
        }
    }
}

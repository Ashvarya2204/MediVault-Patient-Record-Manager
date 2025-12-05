package Controller;

import db.DBConnector;
import java.io.*;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 20,
    maxRequestSize = 1024 * 1024 * 25
)
public class UploadPDF extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            session = request.getSession();
            session.setAttribute("message", "Session expired. Please login.");
            session.setAttribute("messageType", "error");
            response.sendRedirect("upload.jsp");
            return;
        }

        String doctormail = (String) session.getAttribute("doctormail");
        String patientEmail = (String) session.getAttribute("patientmail");

        if (doctormail == null) {
            session.setAttribute("message", "Doctor not logged in.");
            session.setAttribute("messageType", "error");
            response.sendRedirect("upload.jsp");
            return;
        }

        if (patientEmail == null) {
            session.setAttribute("message", "Please verify patient first.");
            session.setAttribute("messageType", "error");
            response.sendRedirect("upload.jsp");
            return;
        }

        try {
            Part filePart = request.getPart("pdfFile");
            if (filePart == null || filePart.getSize() == 0) {
                session.setAttribute("message", "No file selected.");
                session.setAttribute("messageType", "error");
                response.sendRedirect("upload.jsp");
                return;
            }

            String submittedName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            if (submittedName == null || submittedName.trim().isEmpty()) {
                submittedName = "report_" + System.currentTimeMillis() + ".pdf";
            }

            String uploadFolder = getServletContext().getRealPath("") +
                    File.separator + "uploads" + File.separator + patientEmail;

            File folder = new File(uploadFolder);
            if (!folder.exists()) folder.mkdirs();

            String fullPath = uploadFolder + File.separator + submittedName;
            filePart.write(fullPath);

            // DB entry
            String notes = request.getParameter("reportNotes");

            try (Connection con = DBConnector.getConnection()) {
                String q = "INSERT INTO uploaded_files (user_email, file_name, report_notes) VALUES (?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(q);
                ps.setString(1, patientEmail);
                ps.setString(2, submittedName);
                ps.setString(3, notes);
                ps.executeUpdate();
            }

            session.setAttribute("message", "Report uploaded successfully!");
            session.setAttribute("messageType", "success");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "Upload failed: " + e.getMessage());
            session.setAttribute("messageType", "error");
        }

        response.sendRedirect("upload.jsp");
    }
}

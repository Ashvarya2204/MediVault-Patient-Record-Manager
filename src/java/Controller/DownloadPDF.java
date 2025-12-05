package Controller;

import db.DBConnector;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class DownloadPDF extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fileIdStr = request.getParameter("fileId");
        System.out.println("DOWNLOAD REQUEST → fileId = " + fileIdStr);

        if (fileIdStr == null || fileIdStr.trim().isEmpty()) {
            showAlert(response, "Invalid Request", "File ID missing.");
            return;
        }

        try (Connection con = DBConnector.getConnection()) {

            // Fetch file info
            PreparedStatement ps = con.prepareStatement(
                "SELECT user_email, file_name FROM uploaded_files WHERE id = ?"
            );
            ps.setInt(1, Integer.parseInt(fileIdStr));
            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                showAlert(response, "File Not Found!", "No file exists with this ID.");
                return;
            }

            String userEmail = rs.getString("user_email");  // folder name (PATIENT email)
            String fileName = rs.getString("file_name");

            System.out.println("FOUND FILE:");
            System.out.println(" → user_email = " + userEmail);
            System.out.println(" → file_name = " + fileName);

            // SESSION CHECK (both doctor and patient allowed)
            HttpSession session = request.getSession(false);
            if (session == null) {
                showAlert(response, "Session Expired", "Please log in first.");
                return;
            }

            String doctorEmail = (String) session.getAttribute("doctormail");
            String patientEmail = (String) session.getAttribute("patientemail");

            System.out.println("Session doctor = " + doctorEmail);
            System.out.println("Session patient = " + patientEmail);

            // PERMISSION CHECK
            boolean allowed = false;

            if (doctorEmail != null) allowed = true;              // doctor can download any patient file
            if (patientEmail != null && patientEmail.equals(userEmail)) allowed = true; // patient downloads their own file

            if (!allowed) {
                showAlert(response, "Access Denied", "You cannot download this report.");
                return;
            }

            // FILE PATH
            String folder = getServletContext().getRealPath("") +
                    "uploads" + File.separator + userEmail + File.separator;

            File file = new File(folder + fileName);
            System.out.println("File path → " + file.getAbsolutePath());

            if (!file.exists()) {
                showAlert(response, "Missing File!", "File not found on server.");
                return;
            }

            // DOWNLOAD
            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");
            response.setContentLengthLong(file.length());

            FileInputStream fis = new FileInputStream(file);
            OutputStream os = response.getOutputStream();

            byte[] buffer = new byte[4096];
            int bytesRead;

            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }

            fis.close();
            os.close();

            System.out.println("DOWNLOAD SUCCESS!");

        } catch (Exception e) {
            e.printStackTrace();
            showAlert(response, "Error", "Unable to download file.");
        }
    }

    private void showAlert(HttpServletResponse response, String title, String text) throws IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<script src='https://cdn.jsdelivr.net/npm/sweetalert2@11'></script>");
        out.println("<script>");
        out.println("Swal.fire({ icon:'error', title:'" + title + "', text:'" + text + "' })"
                + ".then(()=>{ window.history.back(); });");
        out.println("</script>");
    }
}

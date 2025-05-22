package Controller;

import db.DBConnector;
import java.io.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1MB
                 maxFileSize = 1024 * 1024 * 10,  // 10MB
                 maxRequestSize = 1024 * 1024 * 15) // 15MB
public class UploadPDF extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String userEmail = (String) session.getAttribute("userEmail");

        if (userEmail == null) {
            session.setAttribute("message", "User not logged in.");
            session.setAttribute("messageType", "error");
            response.sendRedirect("upload.jsp");
            return;
        }

        try {
            Part filePart = request.getPart("pdfFile");
            String fileName = getFileName(filePart);

            // Store in user-specific folder: uploads/user@gmail.com/
            String uploadPath = getServletContext().getRealPath("") + "uploads" + File.separator + userEmail;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            // Save file to server
            filePart.write(uploadPath + File.separator + fileName);

            // Save record in DB
            saveFileRecord(userEmail, fileName);

            session.setAttribute("message", "PDF uploaded successfully!");
            session.setAttribute("messageType", "success");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "Failed to upload PDF. Please try again.");
            session.setAttribute("messageType", "error");
        }

        response.sendRedirect("upload.jsp");
    }

    // Extracts the filename from the file part
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String token : contentDisp.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "unknown.pdf";
    }

    // Saves record in DB
    private void saveFileRecord(String email, String fileName) {
        try {
            Connection con = DBConnector.getConnection();
            String sql = "INSERT INTO uploaded_files (user_email, file_name) VALUES (?, ?)";
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, email);
            stmt.setString(2, fileName);
            stmt.executeUpdate();
            stmt.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

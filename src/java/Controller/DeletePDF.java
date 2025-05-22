package Controller;

import db.DBConnector;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

public class DeletePDF extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fileName = request.getParameter("fileName");
        int fileId = Integer.parseInt(request.getParameter("fileId"));

        // Delete file from server
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File file = new File(uploadPath + File.separator + fileName);
        if (file.exists()) {
            file.delete();
        }

        // Delete record from database
        try {
            Connection conn = DBConnector.getConnection();
            PreparedStatement ps = conn.prepareStatement("DELETE FROM uploaded_files WHERE id=?");
            ps.setInt(1, fileId);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("upload.jsp");
    }
}

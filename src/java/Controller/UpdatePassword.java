package Controller;

import db.DBConnector;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class UpdatePassword extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("userEmail");
        String usertype = (String) session.getAttribute("user_type");
        String newPassword = request.getParameter("password");

        try {
            Connection conn = DBConnector.getConnection();
            String query = "";

            if ("doctor".equalsIgnoreCase(usertype)) {
                query = "UPDATE doctor SET password = ? WHERE Doctormail = ?";
            } else if ("patient".equalsIgnoreCase(usertype)) {
                query = "UPDATE patient SET password = ? WHERE Patientmail = ?";
            } else {
                session.setAttribute("message", "Invalid user type.");
                session.setAttribute("messageType", "error");
                response.sendRedirect("updatepassword.jsp");
                return;
            }

            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, newPassword);
            ps.setString(2, email);

            int rowsUpdated = ps.executeUpdate();
            ps.close();

            if (rowsUpdated > 0) {
                session.setAttribute("message", "Password updated successfully.");
                session.setAttribute("messageType", "success");
            } else {
                session.setAttribute("message", "Password update failed.");
                session.setAttribute("messageType", "error");
            }

            response.sendRedirect("updatepassword.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "An error occurred.");
            session.setAttribute("messageType", "error");
            response.sendRedirect("updatepassword.jsp");
        }
    }
}

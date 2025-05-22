package Controller;

import db.DBConnector;
import java.io.IOException;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Properties;
import java.util.Random;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class SendOTP extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(PasswordOTP.class.getName());
    private static final String FROM_EMAIL = "devendrapatil.032011@gmail.com";
    private static final String APP_PASSWORD = "nhpo yjqf liof ysev"; // Replace this

   public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
   {
        String email = request.getParameter("userEmail");
        System.out.println("email="+email);
        HttpSession session = request.getSession();
        
        if (email == null || email.trim().isEmpty()) {
           email = (String) session.getAttribute("userEmail");
         }

         if (email == null || email.trim().isEmpty()) {
           response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
           response.getWriter().write("Email not found in session.");
           return;
           }
        email = email.replace("'", "''");

        try {
            Statement st=DBConnector.getStatement();        
             String query = 
            "SELECT 'doctor' AS user_type FROM doctor WHERE doctormail = '" + email + "' " +
            "UNION " +
            "SELECT 'patient' AS user_type FROM patient WHERE patientmail = '" + email + "'";
         
            ResultSet rs = st.executeQuery(query);

            if (rs.next()) {
                
               String userType = rs.getString("user_type");
               System.out.println("Email exists in table: " + userType);
            
                String otp = String.format("%06d", new Random().nextInt(999999));
                session.setAttribute("otp", otp);
                session.setAttribute("userEmail", email);
                session.setAttribute("user_type",userType);
                session.setAttribute("otpTime", System.currentTimeMillis());

                Properties props = new Properties();
                props.put("mail.smtp.auth", "true");
                props.put("mail.smtp.starttls.enable", "true");
                props.put("mail.smtp.host", "smtp.gmail.com");
                props.put("mail.smtp.port", "587");

                Session mailSession = Session.getInstance(props, new Authenticator() {
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
                    }
                });

                try {
                    Message message = new MimeMessage(mailSession);
                    message.setFrom(new InternetAddress(FROM_EMAIL));
                    message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(email));
                    message.setSubject("Your OTP Code");
                    message.setContent("<h2>Your OTP is: <b>" + otp + "</b></h2>", "text/html");

                    Transport.send(message);

                    if (request.getParameter("ajax") != null) {
                        response.setContentType("text/plain");
                        response.getWriter().write("resent");
                    } else {
                        request.setAttribute("status", "success");
                        request.getRequestDispatcher("Patientdesk.jsp").forward(request, response);
                    }

                } catch (MessagingException e) {
                    LOGGER.log(Level.SEVERE, "Failed to send OTP", e);
                    request.setAttribute("status", "errorSending");
                    request.getRequestDispatcher("Patientdesk.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("status", "emailNotFound");
                request.getRequestDispatcher("Patientdesk.jsp").forward(request, response);
            }

        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Database error", e);
            request.setAttribute("status", "dbError");
            request.getRequestDispatcher("Patientdesk.jsp").forward(request, response);
        }
    }
}

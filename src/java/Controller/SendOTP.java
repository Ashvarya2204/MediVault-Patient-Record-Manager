
//this page is used for sending the OTP when doctor is going to login the patient desk

package Controller;

import db.DBConnector;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Properties;
import java.util.Random;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.*;
import javax.servlet.http.*;

/**
 * SendOTP servlet:
 * - Expects parameter "email" (full gmail address)
 * - Verifies email exists in patient table, generates OTP, stores in session, sends email
 * - Forwards back to SendOTP.jsp with request attribute "status"
 */
public class SendOTP extends HttpServlet {

    // Replace placeholders with your real sender and app password (keep secure).
    private static final String FROM_EMAIL = "devendrapatil.032011@gmail.com";
    private static final String APP_PASSWORD = "nhpo yjqf liof ysev"; // use actual app password

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            String email = request.getParameter("email"); // matches hidden input in JSP
            System.out.println("Patient email at sendOTP"+email);

            String resend = request.getParameter("resend");
           if ("true".equals(resend)) {

               HttpSession session = request.getSession();
               String patientmail = (String) session.getAttribute("patientmail");

               System.out.println("Resend OTP requested for: " + patientmail);

               if (patientmail == null) {
                   response.getWriter().write("noEmail");
                   return;
               }

               // Generate NEW OTP
               String newOtp = String.format("%06d", new Random().nextInt(999999));

               // Update session
               session.setAttribute("generatedOTP", newOtp);
               session.setAttribute("otpTime", System.currentTimeMillis());

               try {
                   // Prepare email again
                   Properties props = new Properties();
                   props.put("mail.smtp.auth", "true");
                   props.put("mail.smtp.starttls.enable", "true");
                   props.put("mail.smtp.host", "smtp.gmail.com");
                   props.put("mail.smtp.port", "587");

                   Session mailSession = Session.getInstance(props, new javax.mail.Authenticator() {
                       protected PasswordAuthentication getPasswordAuthentication() {
                           return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
                       }
                   });

                   Message message = new MimeMessage(mailSession);
                   message.setFrom(new InternetAddress(FROM_EMAIL));
                   message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(patientmail));
                   message.setSubject("MediVault - OTP Resent");
                   message.setText("Your NEW OTP is: " + newOtp + "\n\nThis OTP is valid for 3 minutes.");

                   Transport.send(message);

                   response.getWriter().write("resent");
                   return;

               } catch (Exception e) {
                   e.printStackTrace();
                   response.getWriter().write("error");
                   return;
               }
           }
        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("status", "emailNotFound");
            request.getRequestDispatcher("Patientdesk.jsp").forward(request, response);
            return;
        }

        try (Connection con = DBConnector.getConnection()) {
            // Check patient exists
            String sql = "SELECT RegistrationID FROM patient WHERE Patientmail = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (!rs.next()) {
                // Email not found
                request.setAttribute("status", "emailNotFound");
                request.getRequestDispatcher("Patientdesk.jsp").forward(request, response);
                rs.close(); ps.close();
                return;
            }
            rs.close(); ps.close();

            // Generate 6-digit OTP
            String otp = String.format("%06d", new Random().nextInt(999999));

            // Store OTP and meta in session
            HttpSession session = request.getSession();
            session.setAttribute("generatedOTP", otp);
            session.setAttribute("otpTime", System.currentTimeMillis());
            session.setAttribute("patientmail", email); // so VerifyOTP and upload can use it

            // Prepare email properties
            Properties props = new Properties();
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587");

            Session mailSession = Session.getInstance(props, new javax.mail.Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
                }
            });

            Message message = new MimeMessage(mailSession);
            message.setFrom(new InternetAddress(FROM_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(email));
            message.setSubject("MediVault - Your OTP");
            message.setText("Your MediVault OTP is: " + otp + "\n\nThis OTP is valid for 3 minutes.");

            Transport.send(message);

            request.setAttribute("status", "success");
            request.getRequestDispatcher("Patientdesk.jsp").forward(request, response);

        } catch (MessagingException me) {
            me.printStackTrace();
            request.setAttribute("status", "errorSending");
            request.getRequestDispatcher("Patientdesk.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("status", "dbError");
            request.getRequestDispatcher("Patientdesk.jsp").forward(request, response);
        }
        
        
    }
}

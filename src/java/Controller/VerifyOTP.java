package Controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

/**
 * VerifyOTP servlet:
 * - Compares OTP entered with the one stored in session
 * - Valid for 3 minutes (180000 ms)
 * - On success sets patientmail in session (so doctor can upload for that patient)
 */
public class VerifyOTP extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String enteredOTP = request.getParameter("otp");
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("generatedOTP") == null) {
            request.setAttribute("verifyStatus", "expired");
            request.getRequestDispatcher("EnterOTP.jsp").forward(request, response);
            return;
        }

        String generatedOTP = (String) session.getAttribute("generatedOTP");
        Long otpTime = (Long) session.getAttribute("otpTime");
        long current = System.currentTimeMillis();

        if (otpTime == null || (current - otpTime) > 3 * 60 * 1000) {
            session.removeAttribute("generatedOTP");
            request.setAttribute("verifyStatus", "expired");
            request.getRequestDispatcher("EnterOTP.jsp").forward(request, response);
            return;
        }

        if (enteredOTP != null && enteredOTP.equals(generatedOTP)) {
            // Verified: keep patient email in session for doctor actions
            String patientEmail = (String) session.getAttribute("patientmail");
            session.setAttribute("patientmail", patientEmail); // ensure present
            session.setAttribute("userEmail", patientEmail);   // friendly alias for other code
            session.removeAttribute("generatedOTP");
            request.setAttribute("verifyStatus", "success");
            request.getRequestDispatcher("EnterOTP.jsp").forward(request, response);
        } else {
            request.setAttribute("verifyStatus", "invalid");
            request.getRequestDispatcher("EnterOTP.jsp").forward(request, response);
        }
    }
}

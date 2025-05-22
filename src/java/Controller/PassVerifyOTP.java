package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


public class PassVerifyOTP extends HttpServlet 
{
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userOTP = request.getParameter("otp");
        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("userEmail");
        String usertype = (String) session.getAttribute("user_type");
        String actualOTP = (String) session.getAttribute("otp");
        long sentTime = (Long) session.getAttribute("otpTime");
        long currentTime = System.currentTimeMillis();

        if (userOTP != null && userOTP.equals(actualOTP) && (currentTime - sentTime) <= 60000) {
            request.setAttribute("otpStatus", "OTP Verified");
        } else if ((currentTime - sentTime) > 60000) {
            request.setAttribute("otpStatus", "OTP expired. Please resend.");
        } else {
            request.setAttribute("otpStatus", "Invalid OTP. Please try again.");
        }

        request.getRequestDispatcher("PassEnterOPT.jsp").forward(request, response);
    }
}

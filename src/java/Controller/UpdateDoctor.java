
package Controller;

import Modle.DoctorUpdateAuthentication;
import dto.DoctorDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class UpdateDoctor extends HttpServlet
{
    public void doGet(HttpServletRequest requset, HttpServletResponse response) throws ServletException, IOException 
    {
        response.sendRedirect("UpdateDoctorProfile.jsp");
    }
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        String registrationid =request.getParameter("registrationid");
        String username = request.getParameter("username");
        String doctorname = request.getParameter("doctorname");
        String doctordob = request.getParameter("doctordob");
        String doctormail = request.getParameter("doctormail");
        String doctorcontact = request.getParameter("doctorcontact");
        String doctoradhaar = request.getParameter("doctoradhaar");
        String doctorgen = request.getParameter("doctorgen");
        String doctorlicense = request.getParameter("doctorlicense");
        String doctorspecialization = request.getParameter("doctorspecialization");
        String doctorexp = request.getParameter("doctorexp");
        String doctoraddress = request.getParameter("doctoraddress");
        String doctorworkaddress = request.getParameter("doctorworkaddress");
        String password= request.getParameter("password");

        System.out.println(registrationid+"\n"+username+"\n"+doctorname+"\n"+doctordob+"\n"+doctormail+"\n"+doctorcontact+"\n"+doctoradhaar+"\n"+doctorgen+"\n"+doctorlicense+"\n"+doctorspecialization+"\n"+doctorexp+"\n"+doctoraddress+"\n"+doctorworkaddress);

        DoctorDTO d1 = new DoctorDTO();
       
        d1.setRegistrationid(registrationid);
        d1.setUsername(username);
        d1.setDoctorname(doctorname);
        d1.setDoctordob(doctordob);
        d1.setDoctormail(doctormail);
        d1.setDoctorcontact(doctorcontact);
        d1.setDoctoradhaar(doctoradhaar);
        d1.setDoctorgen(doctorgen);
        d1.setDoctorlicense(doctorlicense);
        d1.setDoctorspecialization(doctorspecialization);
        d1.setDoctorexp(doctorexp);
        d1.setDoctoraddress(doctoraddress);
        d1.setDoctorworkaddress(doctorworkaddress);
       
        DoctorUpdateAuthentication doctor = new DoctorUpdateAuthentication();
        String update = doctor.updateDoctor(d1);
        
         if(update.equalsIgnoreCase("duplicate_username"))
         {
             HttpSession session=request.getSession(true);
             session.setAttribute("error", "Username already exists!");
             System.out.println("duplicate_username");
             response.sendRedirect("UpdateDoctorProfile.jsp");
         }
         else if(update.equalsIgnoreCase("duplicate_adhaar"))
         {
             HttpSession session=request.getSession(true);
             session.setAttribute("error", "Aadhaar already exists!");
             System.out.println("duplicate_aadhaar");
             response.sendRedirect("UpdateDoctorProfile.jsp");
         }
         else if(update.equalsIgnoreCase("duplicate_email"))
         {
             HttpSession session=request.getSession(true);
             session.setAttribute("error", "Email already exists!");
             System.out.println("duplicate_email");
             response.sendRedirect("UpdateDoctorProfile.jsp");
         }
        else if(update.equalsIgnoreCase("fail"))
        {
                System.out.println("Registration failed..");
                response.sendRedirect("UpdateFail.jsp");
        }
        else if(update.equalsIgnoreCase("true"))
        {      
            HttpSession session=request.getSession(true);
            response.sendRedirect("UpdateSuccsesFull.jsp");
        }  
    }  
}

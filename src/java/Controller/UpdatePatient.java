
package Controller;

import Modle.PatientUpdateAuthentication;
import dto.PatientDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


public class UpdatePatient extends HttpServlet
{
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException     
    {
        response.sendRedirect("UpdatePatientProfile.jsp");
    }
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException     
    {
        String registrationid =request.getParameter("registrationid");
        String username = request.getParameter("username");
        String patientname = request.getParameter("patientname");
        String patientmail = request.getParameter("patientmail");
        String patientcontact = request.getParameter("patientcontact");
        String patientadhaar= request.getParameter("patientadhaar");
        String patientgen = request.getParameter("patientgen");
        String patientdob = request.getParameter("patientdob");
        String patientblood = request.getParameter("patientblood");
        String patientadd = request.getParameter("patientadd");
        
        System.out.println(registrationid+"\n"+username+"\n"+patientname+"\n"+patientmail+"\n"+patientcontact+"\n"+patientadhaar+"\n"+patientgen+"\n"+patientdob+"\n"+patientblood+"\n"+patientadd);

        PatientDTO p1 = new PatientDTO();
        p1.setRegistrationid(registrationid);
        p1.setUsername(username);
        p1.setPatientname(patientname);
        p1.setPatientmail(patientmail);
        p1.setPatientcontact(patientcontact);
        p1.setPatientadhaar(patientadhaar);
        p1.setPatientgen(patientgen);
        p1.setPatientdob(patientdob);
        p1.setPatientblood(patientblood);
        p1.setPatientadd(patientadd);
        
        PatientUpdateAuthentication pua = new PatientUpdateAuthentication();
        boolean update = pua.updatePatient(p1);
        
        if(update)
         response.sendRedirect("PatientUpdateSuccessFull.jsp");
        else
          response.sendRedirect("UpdateFail1.jsp");
    }   
}  

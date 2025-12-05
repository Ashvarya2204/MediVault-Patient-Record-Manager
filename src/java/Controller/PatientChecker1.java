
package Controller;

import Modle.PatientAuthenticator;
import dto.PatientDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class PatientChecker1 extends HttpServlet
{
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        response.sendRedirect("Patient_Registration.jsp");
    }
     public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        
        /* this is used to check the password fides
        if(password==null || password1==null || !password.equals(password1))
        {
            System.out.println("Password fildes does not match");
            response.sendRedirect("Patent_Registration.jsp");
        }*/
        String username =request.getParameter("username");
        String patientname = request.getParameter("patientname");
        String patientmail = request.getParameter("patientmail");
        String patientcontact = request.getParameter("patientcontact");
        String patientadhaar= request.getParameter("patientadhaar");
        String patientgen = request.getParameter("patientgen");
        String patientdob = request.getParameter("patientdob");
        String patientblood = request.getParameter("patientblood");
        String patientadd = request.getParameter("patientadd");
        String password= request.getParameter("password");
        String password1 = request.getParameter("password1");
        String RegistrationID = generateRegistrationId(patientname, patientdob);

        System.out.println(username+"\n"+patientname+"\n"+patientmail+"\n"+patientcontact+"\n"+patientadhaar+"\n"+patientgen+"\n"+patientdob+"\n"+patientblood+"\n"+patientadd+"\n"+password);

        PatientDTO p1 = new PatientDTO();
        p1.setUsername(username);
        p1.setPatientname(patientname);
        p1.setPatientmail(patientmail);
        p1.setPatientcontact(patientcontact);
        p1.setPatientadhaar(patientadhaar);
        p1.setPatientgen(patientgen);
        p1.setPatientdob(patientdob);
        p1.setPatientblood(patientblood);
        p1.setPatientadd(patientadd);
        p1.setPassword(password);
        p1.setRegistrationid(RegistrationID);

        PatientAuthenticator P1 = new PatientAuthenticator();
        String register = P1.isRegister(p1);
       //String RegistrationID=register;

        if(register.equalsIgnoreCase("duplicate_username"))
         {
             HttpSession session=request.getSession(true);
             session.setAttribute("error", "Username already exists!");
             System.out.println("duplicate_username");
             response.sendRedirect("Patent_Registration.jsp");
         }
         else if(register.equalsIgnoreCase("duplicate_adhaar"))
         {
             HttpSession session=request.getSession(true);
             session.setAttribute("error", "Aadhaar already exists!");
             System.out.println("duplicate_aadhaar");
             response.sendRedirect("Patent_Registration.jsp");
         }
         else if(register.equalsIgnoreCase("duplicate_email"))
         {
             HttpSession session=request.getSession(true);
             session.setAttribute("error", "Email already exists!");
             System.out.println("duplicate_email");
             response.sendRedirect("Patent_Registration.jsp");
         }
        else if(register.equalsIgnoreCase("fail"))
        {
                System.out.println("Registration failed..");
                response.sendRedirect("PatientRegistrationFailed.jsp");
        }
        else
        {      
           // String RegistrationID=register;
            HttpSession session=request.getSession(true);
            session.setAttribute("patientname",patientname);
            System.out.println("patient name"+patientname);
            session.setAttribute("RegistrationID",RegistrationID);
            System.out.println("reg id "+RegistrationID);
            response.sendRedirect("PatientRegistrationSuccess.jsp");
        }  
    }
    private String generateRegistrationId(String name, String birthdate) 
   {
        String namePart = name.length() >= 3 ? name.substring(0, 3).toUpperCase() : name.toUpperCase();
        String[] dateParts = birthdate.split("-"); //ye ek array hai yyyy-mm-dd ka 
        String day = dateParts[2];
        String month = dateParts[1];
        return namePart + day + month;
   }
}

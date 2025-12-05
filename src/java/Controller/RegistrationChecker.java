
package Controller;

import Modle.RegistrationAuthenticator;
import dto.DoctorDTO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class RegistrationChecker extends HttpServlet
{
    public void doGet(HttpServletRequest requset, HttpServletResponse response) throws ServletException, IOException 
    {
        response.sendRedirect("Doctor_Registration.jsp");
    }
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        String username=request.getParameter("username");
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
        String password = request.getParameter("password");
        String password1 = request.getParameter("password1");
        String RegistrationID = generateRegistrationId(doctorname, doctordob);

        System.out.println(username+"\n"+doctorname+"\n"+doctordob+"\n"+doctormail+"\n"+doctorcontact+"\n"+doctoradhaar+"\n"+doctorgen+"\n"+doctorlicense+"\n"+doctorspecialization+"\n"+doctorexp+"\n"+doctoraddress+"\n"+doctorworkaddress+"\n"+password);
        DoctorDTO d1 = new DoctorDTO();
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
        d1.setPassword(password);
        d1.setRegistrationid(RegistrationID);
         
        RegistrationAuthenticator R1 = new RegistrationAuthenticator();
        String register = R1.isRegister(d1);
        //String RegistrationID=register;
        //String user="",adhaar="",mail="",error="";
        
         if(register.equalsIgnoreCase("duplicate_username"))
         {
             HttpSession session=request.getSession(true);
             session.setAttribute("error", "Username already exists!");
             System.out.println("duplicate_username");
             response.sendRedirect("Doctor_Registration.jsp");
         }
         else if(register.equalsIgnoreCase("duplicate_adhaar"))
         {
             HttpSession session=request.getSession(true);
             session.setAttribute("error", "Aadhaar already exists!");
             System.out.println("duplicate_aadhaar");
             response.sendRedirect("Doctor_Registration.jsp");
         }
         else if(register.equalsIgnoreCase("duplicate_email"))
         {
             HttpSession session=request.getSession(true);
             session.setAttribute("error", "Email already exists!");
             System.out.println("duplicate_email");
             response.sendRedirect("Doctor_Registration.jsp");
         }
        else if(register.equalsIgnoreCase("fail"))
        {
                System.out.println("Registration failed..");
                response.sendRedirect("DoctorRegistrationFailed.jsp");
        }
        else if(register.equalsIgnoreCase("true"))
        {      
            HttpSession session=request.getSession(true);
            session.setAttribute("doctorname",doctorname);
            System.out.println("doctorname checker:"+doctorname);
            session.setAttribute("RegistrationID",RegistrationID);
            System.out.println("reg id checker :"+RegistrationID);
            response.sendRedirect("DoctorRegistrationSucssesfull.jsp");
        }  
        
    }  
        //Login for genrating registration id
        private String generateRegistrationId(String name, String birthdate) 
        {
        String namePart = name.length() >= 3 ? name.substring(0, 3).toUpperCase() : name.toUpperCase();
        String[] dateParts = birthdate.split("-"); //ye ek array hai yyyy-mm-dd ka 
        String day = dateParts[2];
        String month = dateParts[1];
        return namePart + day + month;
   }
}

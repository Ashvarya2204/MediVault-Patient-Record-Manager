package Controller;

import Modle.LoginAuthenticator;
import dto.LoginDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginChecker extends HttpServlet 
{
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
         response.sendRedirect("Login.jsp");
    }
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String loginas = request.getParameter("loginas");
        String loginwith = request.getParameter("loginwith");
        String loginvalue= request.getParameter("loginvalue");
        String password = request.getParameter("password");
        System.out.println(loginas+"\n"+loginwith+"\n"+loginvalue+"\n"+password);
        
        LoginDTO login = new LoginDTO();
        login.setLoginas(loginas);
        login.setLoginwith(loginwith);
        login.setLoginvalue(loginvalue);
        login.setPassword(password);
        
        LoginAuthenticator l1 = new LoginAuthenticator();
        LoginDTO login1 = l1.isLogin(login); //object catch kiya 
        
        if (login1!= null)
        {
          // Successful login
           if(loginas.equals("doctor"))
           {
               HttpSession session=request.getSession(true);
               String doctorname=login1.getDoctorname();
               String RegistrationID = login1.getRegistrationID(); 
               String doctormail=login1.getDoctormail();
               session.setAttribute("doctorname",doctorname);
               session.setAttribute("RegistrationID",RegistrationID);
               session.setAttribute("doctormail",doctormail);
               System.out.println(doctorname);
               System.out.println(RegistrationID);
               System.out.println(doctormail);

               response.sendRedirect("DoctorHome.jsp");
           }
           else if(loginas.equals("patient"))
           {
               HttpSession session=request.getSession(true);
               String patientname=login1.getPatientname();
               String RegistrationID = login1.getRegistrationID(); 
               String patientmail=login1.getPatientmail();
               session.setAttribute("patientname",patientname);
               session.setAttribute("RegistrationID",RegistrationID);
               session.setAttribute("patientmail",patientmail);
               System.out.println(patientname);
               System.out.println(RegistrationID);
               System.out.println(patientmail);

               response.sendRedirect("PatientHome.jsp");
           }
        }
      else 
        {
             response.sendRedirect("loginfail.jsp");
        }  
    }
}

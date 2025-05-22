
package Modle;

import db.DBConnector;
import dto.LoginDTO;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class LoginAuthenticator 
{
     String tablename="",tableEmail="",tablePatientname="",tablePassword="",tableRegistrationid ="",doctor="",patient="",aadhaarnumber="",username="",registrationid="",query="",query1="";
     
    public LoginDTO isLogin(LoginDTO ulogin)
    {
        //jab ye final banauge tb video dekhna hai 39 wala
        String loginas = ulogin.getLoginas();
        String loginwith = ulogin.getLoginwith();
        String loginvalue = ulogin.getLoginvalue();
        String password = ulogin.getPassword();
        System.out.println(loginas+loginwith+loginvalue+password);
       
        try
        {
            Statement st = DBConnector.getStatement();
            if(loginas.equals("doctor"))
            {
                if(loginwith.equals("aadhaar number"))
                   query="SELECT password,doctorname,RegistrationID,doctormail from doctor where Doctoradhaar ='"+loginvalue+"'";
                else if(loginwith.equals("username"))
                   query ="SELECT password,doctorname,RegistrationID,doctormail from doctor where Username ='"+loginvalue+"'";
                else if(loginwith.equals("registration id"))  
                   query ="SELECT password,doctorname,RegistrationID,doctormail from doctor where RegistrationID ='"+loginvalue+"'";  
            }
            else if(loginas.equals("patient"))
            {
                if(loginwith.equals("aadhaar number"))
                   query ="SELECT password,patientname,RegistrationID,patientmail from patient where Patientadhaar ='"+loginvalue+"'";
                else if(loginwith.equals("username"))
                   query ="SELECT password,patientname,RegistrationID,patientmail from patient where Username ='"+loginvalue+"'";
                else if(loginwith.equals("registration id"))  
                   query ="SELECT password,patientname,RegistrationID,patientmail from patient where RegistrationID ='"+loginvalue+"'";
            }
               System.out.println("Query="+query);
               ResultSet rs = st.executeQuery(query); 
               
               if (rs.next()) 
               {
                       tablePassword = rs.getString(1);
                       tablename = rs.getString(2);
                       tableRegistrationid= rs.getString(3);
                       tableEmail=rs.getString(4);

                   if (password.equals(tablePassword)) 
                   {
                        LoginDTO log = new LoginDTO();
                        log.setLoginas(loginas);
                        log.setDoctorname(loginas.equals("doctor") ? tablename: null);
                        System.out.println(tablename);
                        log.setDoctormail(tableEmail);
                        log.setPatientname(loginas.equals("patient") ?tablename : null);
                        System.out.println(tablename);
                        log.setPatientmail(tableEmail);
                        log.setRegistrationID(tableRegistrationid);
                        System.out.println(tableRegistrationid);
                        return log; //object return kiya 
                    }
                }   
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return null;
    }
}

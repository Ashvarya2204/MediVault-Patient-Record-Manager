
package Modle;

import db.DBConnector;
import dto.PatientDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class PatientAuthenticator 
{
    public String isRegister(PatientDTO patient)
    {
        try
        {
          Statement st = DBConnector.getStatement();
          String username = patient.getUsername();
          ResultSet rs1= st.executeQuery("Select * from patient where username ='"+username+"'");
          if(rs1.next())
              return "duplicate";
               
        String patientname = patient.getPatientname();
        String patientmail = patient.getPatientmail();
        String patientcontact = patient.getPatientcontact();
        String patientadhaar= patient.getPatientadhaar();
        String patientgen = patient.getPatientgen();
        String patientdob = patient.getPatientdob();
        String patientblood = patient.getPatientblood();
        String patientadd = patient.getPatientadd();
        String password= patient.getPassword();
        String RegistrationID =patient.getRegistrationid();

         System.out.println(username+"\n"+patientname+"\n"+patientmail+"\n"+patientcontact+"\n"+patientadhaar+"\n"+patientgen+"\n"+patientdob+"\n"+patientblood+"\n"+patientadd+"\n"+password);
         String query1 = "INSERT INTO patient(`RegistrationID`,`Username`,`Patientname`,`Patientmail`,`Patientcontact`,`Patientadhaar`,`Patientgen`,`Patientdob`,`Patientblood`,`Patientadd`,`Password`) VALUES('"+RegistrationID+"','"+username+"','"+patientname+"','"+patientmail+"','"+patientcontact+"','"+patientadhaar+"','"+patientgen+"','"+patientdob+"','"+patientblood+"','"+patientadd+"','"+password+"')";
           int i=st.executeUpdate(query1);
           //String RegistrationID="";
         
         if(i>0)
         {
             /*login for taking return registration id from database
             ResultSet rs =st.executeQuery("Select RegistrationID from patient where username ='"+username+"'");
             if(rs.next())
             {
             RegistrationID = rs.getString(1);
             System.out.println("reg id1"+RegistrationID);
             return RegistrationID;
             }*/
             return "true";
         }
         }
       catch(SQLException e)
        {
            System.out.println(e);
        }
    return "fail";
    }
}
   

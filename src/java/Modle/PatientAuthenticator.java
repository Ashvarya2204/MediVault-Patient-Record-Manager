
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
            String username = patient.getUsername();
            String patientmail = patient.getPatientmail();
            String patientadhaar= patient.getPatientadhaar();
            if (isValueExists("username",username)) 
                return "duplicate_username";
            if (isValueExists("patientadhaar",patientadhaar)) 
                return "duplicate_adhaar";
            if (isValueExists("patientmail",patientmail)) 
                return "duplicate_email";
            
            Statement st = DBConnector.getStatement();
                
        String patientname = patient.getPatientname();
        String patientcontact = patient.getPatientcontact();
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
            private boolean isValueExists(String column, String value) throws SQLException 
            {
            Statement st = DBConnector.getStatement();
            String query = "SELECT 1 FROM patient WHERE " + column + " = '" + value + "' LIMIT 1"; // limit is used to stop the searching after the first match is found 
            // 1 is for storring 1 or null in the resultSet
            ResultSet rs = st.executeQuery(query);
            return rs.next();
            }
}
   

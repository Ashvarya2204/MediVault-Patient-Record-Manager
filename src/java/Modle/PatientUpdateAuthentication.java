
package Modle;
import db.DBConnector;
import dto.PatientDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;


public class PatientUpdateAuthentication
{
    public boolean updatePatient(PatientDTO patient)
    {
        try
        {
            Connection con = DBConnector.getConnection();
            
            PreparedStatement pst = con.prepareStatement(
                    "UPDATE patient SET username=?, patientname=?, patientmail=?, patientcontact=?,"
                    + "patientadhaar=?, patientgen=?,patientdob=?,patientblood=?,"
                            + "patientadd=? WHERE registrationid=?");    

             pst.setString(1,patient.getUsername());
             pst.setString(2,patient.getPatientname());
             pst.setString(3,patient.getPatientmail());
             pst.setString(4,patient.getPatientcontact());
             pst.setString(5,patient.getPatientadhaar());
             pst.setString(6,patient.getPatientgen());
             pst.setString(7,patient.getPatientdob());
             pst.setString(8,patient.getPatientblood());
             pst.setString(9,patient.getPatientadd());
             pst.setString(10,patient.getRegistrationid());
             
             int i=pst.executeUpdate();
         if(i>0)
             return true;
         }
       catch(SQLException e)
        {
            System.out.println(e);
        }
    return false;
        }
}



package dao;

import db.DBConnector;
import dto.PatientDTO;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

public class PatientDetails
{
    public PatientDTO getPatientData(String RegistrationID)
    {
        PatientDTO p1 = new PatientDTO();
        try
        {
            Statement st = DBConnector.getStatement();
            String query = "SELECT * FROM patient where RegistrationID ='"+RegistrationID+"'";

            System.out.println("Query ="+query);
            ResultSet rs = st.executeQuery(query);
            if(rs.next())
            {
                p1.setUsername(rs.getString(2));
                p1.setPatientname(rs.getString(3));
                p1.setPatientmail(rs.getString(4));
                p1.setPatientcontact(rs.getString(5));
                p1.setPatientadhaar(rs.getString(6));
                p1.setPatientgen(rs.getString(7));
                p1.setPatientdob(rs.getString(8));
                p1.setPatientblood(rs.getString(9));
                p1.setPatientadd(rs.getString(10));
                p1.setPassword(rs.getString(11));
                return p1;
            }
        }
        catch(SQLException e)
        {
           System.out.println(e);
        }
      return null;  
    }
    public ArrayList<PatientDTO> getAllPatientDetails()
    { 
         ArrayList<PatientDTO> P1 = new ArrayList<PatientDTO>();
        try
        {
           Statement st = DBConnector.getStatement();
           ResultSet rs = st.executeQuery("SELECT * FROM patient");
           
           while(rs.next())
           {
                PatientDTO  p1 = new PatientDTO();
                p1.setUsername(rs.getString(1));
                p1.setPatientname(rs.getString(2));
                p1.setPatientmail(rs.getString(3));
                p1.setPatientcontact(rs.getString(4));
                p1.setPatientadhaar(rs.getString(5));
                p1.setPatientgen(rs.getString(6));
                p1.setPatientdob(rs.getString(7));
                p1.setPatientblood(rs.getString(8));
                p1.setPatientadd(rs.getString(9));
                p1.setPassword(rs.getString(10));
                P1.add(p1);
           }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return P1;
    }
}

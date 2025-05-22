
package dao;

import db.DBConnector;
import dto.DoctorDTO;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

public class DoctorDetails 
{
    public DoctorDTO getDoctorData(String RegistrationID)
    {
        DoctorDTO dl = new DoctorDTO();
        try
        {
            Statement st = DBConnector.getStatement();
            String query = "SELECT * FROM doctor where RegistrationID='"+RegistrationID+"'";
            System.out.println("Query ="+query);
            ResultSet rs = st.executeQuery(query);
            if(rs.next())
            {
                dl.setUsername(rs.getString(2));
                dl.setDoctorname(rs.getString(3));
                dl.setDoctordob(rs.getString(4));
                dl.setDoctormail(rs.getString(5));
                dl.setDoctorcontact(rs.getString(6));
                dl.setDoctoradhaar(rs.getString(7));
                dl.setDoctorgen(rs.getString(8));
                dl.setDoctorlicense(rs.getString(9));
                dl.setDoctorspecialization(rs.getString(10));
                dl.setDoctorexp(rs.getString(11));
                dl.setDoctoraddress(rs.getString(12));
                dl.setDoctorworkaddress(rs.getString(13));
                dl.setPassword(rs.getString(14));
                return dl; 
            }
        }
        catch(SQLException e)
        {
           System.out.println(e);
        }
      return null;  
    }
    public ArrayList<DoctorDTO> getAllDoctorDetails() 
//method ka name ArrayList<DoctorDTO> rakha hau kyu ki jo value return ho rhi hai vo ArrayList<DoctorDTO> type ki hai
    {
        ArrayList<DoctorDTO> D1 = new ArrayList<DoctorDTO>(); //humara object DoctorDTO type ka hai islisye hume us class ka name likha hai
        try
        {
            Statement st = DBConnector.getStatement();
            ResultSet rs = st.executeQuery("SELECT * From doctor");
            
            while(rs.next())
            {
                DoctorDTO dl = new DoctorDTO();
                dl.setUsername(rs.getString(1));
                dl.setDoctorname(rs.getString(2));
                dl.setDoctordob(rs.getString(3));
                dl.setDoctormail(rs.getString(4));
                dl.setDoctorcontact(rs.getString(5));
                dl.setDoctoradhaar(rs.getString(6));
                dl.setDoctorgen(rs.getString(7));
                dl.setDoctorlicense(rs.getString(8));
                dl.setDoctorspecialization(rs.getString(9));
                dl.setDoctorexp(rs.getString(10));
                dl.setDoctoraddress(rs.getString(11));
                dl.setDoctorworkaddress(rs.getString(12));
                dl.setPassword(rs.getString(13));
                D1.add(dl);
            }  
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return D1;
    }
    
}

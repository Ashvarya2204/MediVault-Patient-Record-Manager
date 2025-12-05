
package Modle;

import db.DBConnector;
import dto.DoctorDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DoctorUpdateAuthentication
{
    public String updateDoctor(DoctorDTO doctor)
    {
        try 
        {
             if (isValueExists("username",doctor.getUsername())) 
                return "duplicate_username";
             if (isValueExists("doctoradhaar",doctor.getDoctoradhaar())) 
                return "duplicate_adhaar";
             if (isValueExists("doctormail",doctor.getDoctormail())) 
                return "duplicate_email";
            
            Connection con = DBConnector.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "UPDATE doctor SET username=?, doctorname=?, doctordob=?, doctormail=?, " +
                "doctorcontact=?, doctoradhaar=?, doctorgen=?, doctorlicense=?, " +
                "doctorspecialization=?, doctorexp=?, doctoraddress=?, doctorworkaddress=? WHERE registrationid=?"
            );

            // Set parameters in correct order
            pst.setString(1, doctor.getUsername());
            pst.setString(2, doctor.getDoctorname());
            pst.setString(3, doctor.getDoctordob());
            pst.setString(4, doctor.getDoctormail());
            pst.setString(5, doctor.getDoctorcontact());
            pst.setString(6, doctor.getDoctoradhaar());
            pst.setString(7, doctor.getDoctorgen());
            pst.setString(8, doctor.getDoctorlicense());
            pst.setString(9, doctor.getDoctorspecialization());
            pst.setString(10, doctor.getDoctorexp());
            pst.setString(11, doctor.getDoctoraddress());
            pst.setString(12, doctor.getDoctorworkaddress());
            pst.setString(13, doctor.getRegistrationid());  // WHERE clause parameter

            int i = pst.executeUpdate();
             if(i>0)
                 return "true";
        } 
        catch(SQLException e) 
        {
            System.out.println("Update error: " + e.getMessage());
        }
              return "fail";
    }
            private boolean isValueExists(String column, String value) throws SQLException 
            {
            Statement st = DBConnector.getStatement();
            String query = "SELECT 1 FROM doctor WHERE " + column + " = '" + value + "' LIMIT 1"; // limit is used to stop the searching after the first match is found 
            // 1 is for storring 1 or null in the resultSet
            ResultSet rs = st.executeQuery(query);
            return rs.next();
           }
}
 


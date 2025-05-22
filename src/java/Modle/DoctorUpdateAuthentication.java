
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
    public boolean updateDoctor(DoctorDTO doctor)
    {
        try 
        {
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
                 return true;
        } 
        catch(SQLException e) 
        {
            System.out.println("Update error: " + e.getMessage());
        }
            return false;
    }
}
 



package Modle;

import db.DBConnector;
import dto.DoctorDTO;
import dto.LoginDTO;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class RegistrationAuthenticator 
{
    public String isRegister(DoctorDTO doctor)
    {
        try
        {
             String username = doctor.getUsername();
             String doctoradhaar = doctor.getDoctoradhaar();
             String doctormail = doctor.getDoctormail();
            if (isValueExists("username", username)) 
                return "duplicate_username";
            if (isValueExists("doctoradhaar",doctoradhaar)) 
                return "duplicate_adhaar";
            if (isValueExists("doctormail", doctormail)) 
                return "duplicate_email";
            
            Statement st=DBConnector.getStatement();  
            
           /*To check the username ,adhaar already in DB
            String username = doctor.getUsername();
            String doctoradhaar = doctor.getDoctoradhaar();
            String doctormail = doctor.getDoctormail();
            String tableusername="",tableadhaar="",tablemail="";
            System.out.println(username);
            System.out.println(doctoradhaar);
            System.out.println(doctormail);
            ResultSet rs = st.executeQuery("SELECT username,doctoradhaar,doctormail from doctor where username = '"+username+"'");

            if(rs.next())
            {
                tableusername= rs.getString(1);
                tableadhaar=rs.getString(2);
                tablemail=rs.getString(3);
                
                if(username.equals(tableusername))
                return "duplicate_username";
                else if(doctoradhaar.equals(tableadhaar))
                return "duplicate_adhaar";
                else if(doctormail.equals(tablemail))
                return "duplicate_email";          
            }
            // TO check the addhaar number in DB
           // ResultSet rs2 = st.executeQuery("SELECT doctoradhaar from doctor where username = '"+username+"'");
            //if(rs.next())
            //{
                //return "adhaarduplicate";
            //}
            //Connection con = DBConnector.getConnection();
             //PreparedStatement pst = con.prepareStatement("INSERT INTO doctor VALUES(?,?,?,?,?,?,?,?,?,?,?,?)");
                /*pst.setString(2, doctor.getUsername());
                pst.setString(3, doctor.getDoctorname());
                pst.setString(4, doctor.getDoctormail());
                pst.setString(5, doctor.getDoctorcontact());
                pst.setString(6, doctor.getDoctoradhaar());
                pst.setString(7, doctor.getDoctorgen());
                pst.setString(8, doctor.getDoctorlicense());
                pst.setString(9, doctor.getDoctorspecialization());
                pst.setString(10, doctor.getDoctorexp());
                pst.setString(11, doctor.getDoctoraddress());
                pst.setString(12, doctor.getDoctorworkaddress());
                pst.setString(12, doctor.getPassword());*/
            
                String doctorname = doctor.getDoctorname();
                String doctordob = doctor.getDoctordob();
                String doctorcontact = doctor.getDoctorcontact();
                String doctorgen = doctor.getDoctorgen();
                String doctorlicense = doctor.getDoctorlicense();
                String doctorspecialization = doctor.getDoctorspecialization();
                String doctorexp = doctor.getDoctorexp();
                String doctoraddress = doctor.getDoctoraddress();
                String doctorworkaddress = doctor.getDoctorworkaddress();
                String password = doctor.getPassword();
                String RegistrationID = doctor.getRegistrationid();
        
                    System.out.println(username+"\n"+doctorname+"\n"+doctordob+"\n"+doctormail+"\n"+doctorcontact+"\n"+doctoradhaar+"\n"+doctorgen+"\n"+doctorlicense+"\n"+doctorspecialization+"\n"+doctorexp+"\n"+doctoraddress+"\n"+doctorworkaddress+"\n"+password+"\n"+RegistrationID);
                    String query = "INSERT INTO doctor(`RegistrationID`,`Username`,`doctorname`,`doctordob`,`doctormail`,`doctorcontact`,`doctoradhaar`,`doctorgen`,`doctorlicense`,`doctorspecialization`,`doctorexp`,`doctoraddress`,`doctorworkaddress`,`password`) VALUES('"+RegistrationID+"','"+username+"','"+doctorname+"','"+doctordob+"','"+doctormail+"','"+doctorcontact+"','"+doctoradhaar+"','"+doctorgen+"','"+doctorlicense+"','"+doctorspecialization+"','"+doctorexp+"','"+doctoraddress+"','"+doctorworkaddress+"','"+password+"')";
                    int i=st.executeUpdate(query);  //another way to execute query is written above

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
            String query = "SELECT 1 FROM doctor WHERE " + column + " = '" + value + "' LIMIT 1"; // limit is used to stop the searching after the first match is found 
            // 1 is for storring 1 or null in the resultSet
            ResultSet rs = st.executeQuery(query);
            return rs.next();
    }
}

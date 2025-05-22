
package Modle;
import db.DBConnector;
import dto.DoctorDTO;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class RegistrationAuthenticator 
{
    public String isRegister(DoctorDTO doctor)
    {
        try
        {
            Statement st=DBConnector.getStatement();          
            //To check the username already in DB
            String username = doctor.getUsername();
            String doctoradhaar = doctor.getDoctoradhaar();
            System.out.println(username);
            System.out.println(doctoradhaar);
            ResultSet rs = st.executeQuery("SELECT username from doctor where username = '"+username+"'");
            if(rs.next())
            {
                return "duplicate_username";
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
        String doctormail = doctor.getDoctormail();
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

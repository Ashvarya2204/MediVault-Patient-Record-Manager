
package Modle;

import db.DBConnector;
import java.sql.SQLException;
import java.sql.Statement;

public class DoctorDeletion
{
     public boolean isDelete(String registrationid)
    {
        boolean f=false;
        try
        {
            Statement st = DBConnector.getStatement();
            String query = "DELETE FROM doctor WHERE registrationid='"+registrationid+"'";
            int i = st.executeUpdate(query);
            if(i>0)
               f=true;
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        return f;
    } 
}

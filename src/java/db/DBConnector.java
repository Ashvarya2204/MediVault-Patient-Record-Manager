
package db;

import java.sql.Statement;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnector
{
    static Connection con = null;
    static Statement st = null;
   
    static
    {
    try
    {
        Class.forName("com.mysql.jdbc.Driver");
        System.out.println("Driver Loaded");
        
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/db1","root","root");
        System.out.println("Connected");
        
         st = con.createStatement();
    }
    catch(ClassNotFoundException e)
    {
        System.out.println(e);
    }
    catch(SQLException e)
    {
        System.out.println(e);
    }
    }
    public static Connection getConnection()
    {
        return con;
    }
    public static java.sql.Statement getStatement()
    {
        return st;
    }
     
}

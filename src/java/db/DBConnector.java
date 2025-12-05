package db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class DBConnector {

    // Database details (update if needed)
    private static final String URL = "jdbc:mysql://localhost:3306/db1";
    private static final String USER = "root";
    private static final String PASSWORD = "root";

    static {
        try {
            // Load MySQL driver
            Class.forName("com.mysql.jdbc.Driver");
            System.out.println("✅ MySQL Driver Loaded Successfully");
        } catch (ClassNotFoundException e) {
            System.out.println("❌ Driver Loading Failed: " + e.getMessage());
        }
    }

    /**
     * Always returns a new Connection
     * This prevents "No operations allowed after connection closed" error
     */
    public static Connection getConnection() {
        try {
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("✅ Database Connected Successfully");
            return con;
        } catch (SQLException e) {
            System.out.println("❌ Connection Error: " + e.getMessage());
            return null;
        }
    }

    /**
     This part of code always returns a new Statement Each query/operation will use a fresh statement
     */
    public static Statement getStatement() {
        try {
            Connection con = getConnection();
            if (con != null) {
                return con.createStatement();
            } else {
                System.out.println("❌ Cannot create Statement — Connection is null");
                return null;
            }
        } catch (SQLException e) {
            System.out.println("❌ Statement Creation Error: " + e.getMessage());
            return null;
        }
    }
}

/*

this code is gving the error of No operations allowed after connection closed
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
*/
package com.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    static Connection con;
    public static  Connection dbConnect(){

        // Step 1: loading the driver
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    IO.println("Driver loaded ...");
} catch (ClassNotFoundException e) {
    IO.println("Driver Issue" + e.getMessage());
}
// 2. Establish connection
        try{
           con= DriverManager.getConnection("JDBC:mysql://localhost:3306/lms",
                   "root",
                   "Aish@890");
           IO.println("Connection Established"+ con);
        }
        catch(SQLException e){
            IO.println("Connection issue " + e.getMessage());
        }
        return con;
    }
    public static  void dbClose(){
        try{
            if(!con.isClosed()){
                con.close();
                IO.println("Db Connection closed..");
            }

        }
        catch(SQLException e){
            IO.println("DB close issue " + e.getMessage());
        }
    }
    void main (){
        DBConnection.dbConnect();
        DBConnection.dbClose();
    }

}

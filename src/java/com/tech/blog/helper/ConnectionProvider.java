/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.tech.blog.helper;
import java.util.*;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author shubham khedekar
 */
public class ConnectionProvider {
    private static Connection con;
    //con is static variable its value will not be changes untill someone changes it intentionally
    //Threfore, once we call below method it will set value in con variable, will not be blank/null untill we do it
    //manually
    //It is necessary to call below method from other class to make connection with databases
    
    public static Connection getConnection(){
        try {
            if(con==null){

                //create connection here using Jdbc concept and DriverManager
                Class.forName("com.mysql.jdbc.Driver");

                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/techblog", "root", "Sh1234567@");
            }
            
        } catch (Exception ex) {
            ex.printStackTrace();
        }
   
        return con;
    }
}

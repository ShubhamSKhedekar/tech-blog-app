/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.tech.blog.dao;
import com.tech.blog.entities.User;
import java.util.*;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * @author shubham khedekar
 */
public class UserDao {
    private Connection con;

    public UserDao(Connection con) {
        this.con = con;
    }
    
    //this method will help to update data from form into databse User table
    public boolean saveUser(User user){
        boolean f = false;
        try{
            String query = "insert into user(name, email, password, gender, about) values(?,?,?,?,?)";
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setString(1, user.getName());
            pstmt.setString(2, user.getEmail());
            pstmt.setString(3, user.getPassword());
            pstmt.setString(4, user.getGender());
            pstmt.setString(5, user.getAbout());
            
            pstmt.executeUpdate();
            f=true;
        }
        catch(Exception e){
            e.printStackTrace();
        }
        return f;
    }
    
    //fetch user details by user email and password entered in login page
    public User getUserByEmailAndPassword(String email, String password){
        User user=null;
        
        try {
            String query = "select * from user where email=? and password=?";
            PreparedStatement pstmt = con.prepareStatement(query);
            
            pstmt.setString(1, email);
            pstmt.setString(2, password);
            
            //pstmt.executeQuery() will return Resultset
            //resultset is set of single or more rows of database table - according query made
            //Resultset consists of pointer initially pointing towards to null
            ResultSet set = pstmt.executeQuery();
            
            if(set.next()){
                //we got one unique row form table according to query
                
                //create new user object and set all fetch values to that user object
                user = new User();
                //fetch feild values from set
                int id = set.getInt("id");
                String name = set.getString("name");
                String  gender = set.getString("gender");
                String about = set.getString("about");
                Timestamp date = set.getTimestamp("rdate");
                String profile = set.getString("profile");
                
                //set fetched values to user object
                user.setId(id);
                user.setName(name);
                user.setEmail(email);
                user.setPassword(password);
                user.setGender(gender);
                user.setAbout(about);
                user.setDate(date);
                user.setProfile(profile);   
            }
            
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        
        return user;
    }
    
    //update user details in database
    public boolean updateUser(User user){
        boolean flag = false;
        try {
            String query = "update user set name=?, email=?, password=?, about=?, profile=? where id=?";
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setString(1, user.getName());
            pstmt.setString(2, user.getEmail());
            pstmt.setString(3, user.getPassword());
            pstmt.setString(4, user.getAbout());
            pstmt.setString(5, user.getProfile());
            pstmt.setInt(6, user.getId());
            
            pstmt.executeUpdate();
            flag=true;
         
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        
        return flag;
    }
    
}

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.tech.blog.dao;

import com.tech.blog.entities.Category;
import com.tech.blog.entities.Post;
import java.util.*;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
/**
 *
 * @author shubham khedekar
 */
public class PostDao {
    private Connection con;
    
    //constructor
    public PostDao(Connection con) {
        this.con = con;
    }
    
    //to display categories in select-options dropdown
    public ArrayList<Category> getAllCategories(){
        ArrayList <Category> list = new ArrayList <Category> ();
        try {
            String query = "select * from categories";
            Statement stmt = con.createStatement();
            ResultSet set = stmt.executeQuery(query);
            
            while(set.next()){
                int cId1 = set.getInt("cId");
                String cName1= set.getString("cName");
                String cDescrition1 = set.getString("cDescription");
                
                Category c = new Category(cId1, cName1, cDescrition1);
                list.add(c);
            }
            
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return list;
    }
    
    //send blog post details to database
    public boolean savePost(Post post){
        boolean f=false;
        try {    
            String query = "insert into posts (pTitle, pContent, pCode, pPic, catId, userId ) values(?,?,?,?,?,?)";
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setString(1, post.getpTitle());
            pstmt.setString(2, post.getpContent());
            pstmt.setString(3, post.getpCode());
            pstmt.setString(4, post.getpPic());
            pstmt.setInt(5, post.getCatId());
            pstmt.setInt(6, post.getUserId());
            
            pstmt.executeUpdate();
            f=true;
          
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return f;
    }
    
}

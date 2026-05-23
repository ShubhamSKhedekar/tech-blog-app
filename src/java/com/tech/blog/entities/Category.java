/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.tech.blog.entities;
import java.util.*;
import java.sql.*;
import com.tech.blog.helper.ConnectionProvider;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author shubham khedekar
 */
public class Category {
    private int cId;
    private String cName;
    private String cDescription;
    
    //constructor
    public Category() {
    }

    public Category(String cName, String cDescription) {
        this.cName = cName;
        this.cDescription = cDescription;
    }

    public Category(int cId, String cName, String cDescription) {
        this.cId = cId;
        this.cName = cName;
        this.cDescription = cDescription;
    }
    
    //getters and setters
    public int getcId() {
        return cId;
    }

    public void setcId(int cId) {
        this.cId = cId;
    }

    public String getcName() {
        return cName;
    }

    public void setcName(String cName) {
        this.cName = cName;
    }

    public String getcDescription() {
        return cDescription;
    }

    public void setcDescription(String cDescription) {
        this.cDescription = cDescription;
    }
    
   
}

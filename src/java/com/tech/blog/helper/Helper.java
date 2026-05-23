/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.tech.blog.helper;
import java.io.*;
import java.io.InputStream;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author shubham khedekar
 */
public class Helper {
    
    public boolean deleteProfileFile(String path){
        //delete file from path given
        File file = new File(path);       
        return file.delete();
    }
    
    public boolean saveProfileFile(InputStream is , String path){
        //saveFile
        boolean f = false;
        try {  
            byte b []= new byte[is.available()];
            is.read(b);
            
            FileOutputStream fos = new FileOutputStream(path);
            fos.write(b);
            fos.flush();
            fos.close();
            f=true;
            
        } catch (Exception ex) {            
            ex.printStackTrace();
        }
        return f;
    }
}

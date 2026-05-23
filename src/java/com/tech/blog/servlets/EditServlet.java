/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.tech.blog.servlets;

import java.io.*;
import java.lang.Thread;  
import com.tech.blog.dao.UserDao;
import com.tech.blog.entities.Message;
import com.tech.blog.entities.User;
import com.tech.blog.helper.ConnectionProvider;
import com.tech.blog.helper.Helper;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/**
 *
 * @author shubham khedekar
 */
@MultipartConfig
public class EditServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet EditServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("Welcome to EditServlet Page");
            
            //fetch user feild updated data
            String updatedEmail = request.getParameter("uEditEmail");
            String updatedName = request.getParameter("uEditName");
            String updatedPswd = request.getParameter("uEditPswd");
            String updatedAbout = request.getParameter("uEditAbout");
            Part part = request.getPart("uEditProfile");
            String newProfile = part.getSubmittedFileName();           
            
            HttpSession session = request.getSession();
            User userData =(User) session.getAttribute("cUser");
            
            //testcase- if user without selecting profile pic clicks save
//            if(newProfile=="" || newProfile==null){
//                out.println("Profile is blank");
//                userData.setName(updatedName);
//                userData.setEmail(updatedEmail);
//                userData.setPassword(updatedPswd);
//                userData.setAbout(updatedAbout);
//                userData.setProfile("default.jpg");
//                
//                //call user dao method to update details in db
//                UserDao dao1 = new UserDao(ConnectionProvider.getConnection());
//                boolean updated1 = dao1.updateUser(userData);
//                
//                if(updated1==true){
//                    out.println("Details Updated");
//                }else{
//                    out.println("Details Not Updtaed");
//                }
//                
//                try {
//                    Thread.sleep(2000);
//                } catch (Exception ex) {
//                    ex.printStackTrace();
//                }
//            }
//            if(userData.getProfile().equals("default.jpg")){
//                response.sendRedirect("profile.jsp");
//            }
            
            
            //set user object with updated feilds
            userData.setName(updatedName);
            userData.setEmail(updatedEmail);
            userData.setPassword(updatedPswd);
            userData.setAbout(updatedAbout);
            String oldProfileFile = userData.getProfile();
            userData.setProfile(newProfile);
            
            //call user dao method to update details in db
            UserDao dao = new UserDao(ConnectionProvider.getConnection());
            boolean updated = dao.updateUser(userData);
            
            if(updated==true){                            
                //out.println("Details Updated");               
                Helper helper = new Helper();
                
                //deleting old profile file
                String oldProfilePath = request.getRealPath("/")+"pics"+ File.separator + oldProfileFile;
                helper.deleteProfileFile(oldProfilePath);
                
                //updating & saving profile pic file
                String path = request.getRealPath("/")+"pics"+ File.separator + userData.getProfile();
                boolean f = helper.saveProfileFile(part.getInputStream(), path);
                if(f==true){
                    out.println("Success");
                    //print success message in profile.jsp about Profile updation successfully
                    Message msg = new Message("Profile details updated!" , "Success", "alert-success");
                    session.setAttribute("msg", msg);     
                }
                else{
                    out.println("Failed1");
                    //print success message in profile.jsp about Profile updation successfully
                    Message msg = new Message("Profile details not updated!" , "Error", "alert-danger");
                    session.setAttribute("msg", msg);                 
                }           
            }
            else{
                out.println("Failed2");
                //print success message in profile.jsp about Profile updation successfully
                Message msg = new Message("Profile details not updated!" , "Error", "alert-danger");
                session.setAttribute("msg", msg);

            }
            
            //delay
            try{
                Thread.sleep(1000);
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            
            response.sendRedirect("profile.jsp");
            
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}

<%-- 
    Document   : index
    Created on : 14-Dec-2023, 4:48:21 PM
    Author     : shubham khedekar
--%>
<%@page import="java.util.*"%>
<%@page import="java.sql.*"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page  %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Welcome Page</title>
        
<!--        Bootstrap css-->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<!--        My css file-->
        <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>

    </head>
    <body>
        <!--<h1>Hello World!</h1>-->
        <!--{<%
            Connection con1 = ConnectionProvider.getConnection();
        %>}-->
        <!--<div>Connection is : <b><%= con1 %></b></div>-->
        
<!--        Navbar-->
        <%@include file="navbar.jsp" %>
        
        <div class="container-fluid p-bg text-white py-3 context">
            <div class="jumbotron ">
                <div class="container p-5">
                    <div class="text-content">
                    <p class="display-4">Hello! Welcome to TechBlog</p>
                    <p>Computer programming or coding is the composition of sequences of instructions, called programs, 
                        that computers can follow to perform tasks. It involves designing and implementing algorithms, 
                        step-by-step specifications of procedures, by writing code in one or more programming languages.Proficient 
                        programming usually requires expertise in several different subjects, including knowledge of the application 
                        domain, details of programming languages and generic code libraries, specialized algorithms, and formal logic. </p>
                    <p>Programmers typically use high-level programming languages that are more easily intelligible 
                        to humans than machine code, which is directly executed by the central processing unit. </p>
                    </div>
                    <div class="button">
                        <button type="button" class="btn btn-outline-info m-1 text-white btn-lg">
                            <span class="fa fa-send-o"></span> Start! Its Free</button>
                        <a type="button" class="btn btn-outline-info m-1 text-white btn-lg" href="login-page.jsp">
                            <span class="fa fa-sign-in"></span> Login User</a>
                    </div>
                </div>
            </div>
        </div>
        <br>
        <div class="container px-5">
            <div class="row">  
                <div class="col-md-4 mb-2">
                    <div class="card">
                        <div class="card-body">
                          <h5 class="card-title">Card title</h5>
                          <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                          <a href="#" class="btn btn-primary">Read More</a>
                        </div>
                    </div>
                </div>
                
                 <div class="col-md-4 mb-2">
                    <div class="card" >
                        <div class="card-body">
                          <h5 class="card-title">Card title</h5>
                          <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                          <a href="#" class="btn btn-primary">Read More</a>
                        </div>
                    </div>
                </div>
                
               <div class="col-md-4 mb-2">
                    <div class="card" >
                        <div class="card-body">
                          <h5 class="card-title">Card title</h5>
                          <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                          <a href="#" class="btn btn-primary">Read More</a>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="row">  
                <div class="col-md-4 mb-2">
                    <div class="card" >
                        <div class="card-body">
                          <h5 class="card-title">Card title</h5>
                          <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                          <a href="#" class="btn btn-primary">Read More</a>
                        </div>
                    </div>
                </div>
                
                 <div class="col-md-4 mb-2">
                    <div class="card" >
                        <div class="card-body">
                          <h5 class="card-title">Card title</h5>
                          <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                          <a href="#" class="btn btn-primary">Read More</a>
                        </div>
                    </div>
                </div>
                
               <div class="col-md-4 mb-2">
                    <div class="card" >
                        <div class="card-body">
                          <h5 class="card-title">Card title</h5>
                          <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                          <a href="#" class="btn btn-primary">Read More</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js" integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js" integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF" crossorigin="anonymous"></script>
        <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
        
        <script>
            //ajax-jquery
            //check whether jquery ajax is working or not 
            //$(document).ready(function(){
            // alert("Documet ready");
            //});   
        </script>
<!--        my javascript file-->
        <script src="Js/myjs.js" type="text/javascript"></script>
            
    </body>
</html>

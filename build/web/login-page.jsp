<%-- 
    Document   : login-page
    Created on : 17-Dec-2023, 4:08:42 PM
    Author     : shubham khedekar
--%>

<%@page import="com.tech.blog.entities.Message"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Login Page</title>
        <!--        Bootstrap css-->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <!--        My css file-->
        <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    </head>
    <body>
        <%@include file="navbar.jsp" %>
        
<!--    Login page html design-->
    <main class="d-flex justify-content-center align-items-center p-bg context" style="height:85vh; padding-bottom: 7vw; padding-top: 1vw">
        <div class="container">
            <div class="row">
            <div class="card col-sm-6 offset-sm-3 col-md-4 offset-md-4 p-0">
                <div class="card-header text-center p-bg text-white">
                    <span class="fa fa-user-circle" style="font-size:5vh;"></span> 
                    <br> Login Here
                    
                    <%
                        Message msg = (Message) session.getAttribute("msg");
                        if(msg!=null){
                        %>
                            <div class="alert <%= msg.getCssClass() %>" role="alert">
                                <%= msg.getContent() %>
                            </div>
                        <%
                            //this will delete msg attribute
                            session.removeAttribute("msg");
                        }
                    %>
                    
                </div>
                <div class="card-body">
                    <form action="LoginServlet" method="POST">
                        <div class="mb-3">
                          <label for="exampleInputEmail1" class="form-label">Email address</label>
                          <input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" name="uemail">
                          <div id="emailHelp" class="form-text">We'll never share your email with anyone else.</div>
                        </div>
                        <div class="mb-3">
                          <label for="exampleInputPassword1" class="form-label">Password</label>
                          <input type="password" class="form-control" id="exampleInputPassword1" name="upassword">
                        </div>
<!--                        <div class="mb-3 form-check">
                          <input type="checkbox" class="form-check-input" id="exampleCheck1">
                          <label class="form-check-label" for="exampleCheck1">Check me out</label>
                        </div>-->
                        <div class="container text-center">
                            <button type="submit" class="btn btn-primary">Submit</button>
                        </div>
                    </form>    
                </div>
<!--                <div class="card-footer">
                </div>-->
            </div>
            </div>
        </div>
    </main>
    
    
        
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js" integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js" integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF" crossorigin="anonymous"></script>
        <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
        <script>
            //ajax-jquery
            //check whether jquery ajax is working or not 
            //$(document).ready(function(){
            //  alert("Documet ready");
            //});   
        </script>
<!--        my javascript file-->
        <script src="Js/myjs.js" type="text/javascript"></script>
    </body>
</html>

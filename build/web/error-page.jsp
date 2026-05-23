<%-- 
    Document   : error-page
    Created on : 22-Dec-2023, 1:20:56 AM
    Author     : shubham khedekar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page  isErrorPage="true"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Error Page. Something went wrong!!</title>
        <!--        Bootstrap css-->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<!--        My css file-->
        <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <div class="container-fluid text-center p-bg context text-white" style="height: 90vh">
            <div class="container">
                <img src="images/computer.png" alt="Error-Image" class="image-fluid" style="height: 60vh; margin-top: 10px"/>
            </div>
            <div class="display-4">
                Something went wrong!!
            </div>
            <%= exception %>
            <br><!-- comment -->
            <a href="index.jsp" class="btn btn-primary btn-lg">Home</a>
        </div>
    </body>
       
</html>

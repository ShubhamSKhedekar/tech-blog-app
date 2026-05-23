<%-- 
    Document   : register-page
    Created on : 18-Dec-2023, 5:31:39 PM
    Author     : shubham khedekar
--%>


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
        <main class="p-bg context" style="height:110vh;">
            <div class="container">
                <div class="card col-md-6 offset-md-3">
                    <div class="card-header text-center p-bg text-white">
                        <span class="fa fa-user-plus" style="font-size:5vh;"></span> 
                        <br> Register New User  
                    </div>
                    <div class="card-body">
                        <form action="RegisterServlet" method="POST" id="form-reg">
                            <div class="mb-2">
                              <label for="exampleInputName" class="form-label">Name</label>
                              <input type="text" class="form-control" id="exampleInputName" name="user_name">
                            </div>
                            <div class="mb-2">
                              <label for="exampleInputEmail1" class="form-label">Email address</label>
                              <input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" name="user_email">
                              <div id="emailHelp" class="form-text">We'll never share your email with anyone else.
                            </div>
                            
                            <div class="mb-2">
                              <label for="exampleInputPassword1" class="form-label">Password</label>
                              <input type="password" class="form-control" id="exampleInputPassword1" name="user_password">
                            </div>
                            <div class="mb-2">
                                <label for="gender" class="form-label">Gender</label> 
                                <br>
                                <input type="radio" id="gender" name="gender" value="Male"> Male
                                <input type="radio" id="gender" name="gender" value="Female"> Female
                            </div>
                            <div class="mb-2">
                                <label for="exampleFormControlTextarea1" class="form-label">Describe Yourself</label>
                                <textarea class="form-control" id="exampleFormControlTextarea1" rows="2" name="user_about"></textarea>
                            </div>
                            <div class="mb-2 form-check">
                              <input type="checkbox" class="form-check-input" id="exampleCheck1" name="check">
                              <label class="form-check-label" for="exampleCheck1">Agree Terms & Conditions*</label>
                            </div>
                           
                            <div class="text-center">
                                <div class="loader" style="display: none;">
                                    <div class="fa fa-circle-o-notch fa-spin" style="font-size:36px;"></div> 
                                    <div style="font-size:20px;">Please Wait...</div>
                                </div>
                                <button type="submit" class="btn btn-primary submit-button">Submit</button>
                            </div>
                            
                        </form> 
                    </div>
                    </div>
                </div>  
        </main>
        
<!--    Login page html design-->
<!--    <main class="d-flex justify-content-center align-items-center p-bg context" style="height:90vh; padding-bottom: 5vw;">
        <div class="container">
            <div class="row">
            <div class="card col-sm-6 offset-sm-3 col-md-6 offset-md-3 p-0">
                <div class="card-header text-center p-bg text-white">
                    <span class="fa fa-user-plus" style="font-size:5vh;"></span> 
                    <br> Register New User           
                </div>
                <div class="card-body">
                    <form>
                        <div class="mb-2">
                          <label for="exampleInputName" class="form-label">Name</label>
                          <input type="text" class="form-control" id="exampleInputName" >
                        </div>
                        <div class="mb-2">
                          <label for="exampleInputEmail1" class="form-label">Email address</label>
                          <input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp">
                          <div id="emailHelp" class="form-text">We'll never share your email with anyone else.</div>
                        </div>
                        <div class="mb-2">
                          <label for="exampleInputPassword1" class="form-label">Password</label>
                          <input type="password" class="form-control" id="exampleInputPassword1">
                        </div>
                        <div class="mb-2">
                            <label for="gender" class="form-label">Gender</label> <br>
                            <input type="radio" id="gender" name="gender"> Male
                            <input type="radio" id="gender" name="gender"> Female
                        </div>
                        <div class="mb-2">
                            <label for="exampleFormControlTextarea1" class="form-label">Example textarea</label>
                            <textarea class="form-control" id="exampleFormControlTextarea1" rows="2"></textarea>
                        </div>
                        <div class="mb-2 form-check">
                          <input type="checkbox" class="form-check-input" id="exampleCheck1">
                          <label class="form-check-label" for="exampleCheck1">Agree Terms & Conditions*</label>
                        </div>
                        <button type="submit" class="btn btn-primary">Submit</button>
                    </form>    
                </div>
                <div class="card-footer">
                </div>
            </div>

            </div>
        </div>
    </main>
    -->
        
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js" integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js" integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF" crossorigin="anonymous"></script>
        <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>
        <script>
            //ajax-jquery
            //check whether jquery ajax is working or not 
            $(document).ready(function(){
              
                $("#form-reg").on("submit", function(event){
                    console.log("submitted");
                    event.preventDefault();
                    let form = new FormData(this);
                    
                    $(".loader").show();
                    $(".submit-button").hide();
                    
                    //send form data to servlet
                    //use ajax
                    $.ajax({
                        url:"RegisterServlet",
                        type:"POST",
                        data: form,
                        
                        success: function(data, textStatus, jqXHR){
                            console.log(data);
                                $(".loader").hide();
                                $(".submit-button").show();
                                
                                if(data.trim()==="Success"){
                                    //using sweet alert Jquery -ref from internet
                                    swal("Registered succesfully. Redirecting to login page.")
                                    .then((value) => {
                                      window.location = "login-page.jsp";
                                    });
                                }
                                else if(data.trim()==="Kindly please check Terms&Conditions first!"){
                                    swal("Kindly please check Terms & Conditions first!");
                                }
                                else{
                                    swal("Something went wrong. Try again later.");
                                }
                                                              
                        },
                        error: function(jqXHR, textStatus, errorThrown){
                            console.log(jqXHR);
                                $(".loader").hide();
                                $(".submit-button").show();  
                                
                                swal("Something went wrong. Try again later.");
                                
                        },
                        processData: false,
                        contentType: false
                        //when we set contentType as false - it signals (servlet to which ajax calls)
                        //to not know about content being dent to it - servlet does not know whether its html/text/images etc
                        //therefore we MultipartConfig annotations for that servlet
                        //Otherwise it will not success
                    });
                });
            });   
            
            
        </script>
<!--        my javascript file-->
        <script src="Js/myjs.js" type="text/javascript"></script>
    </body>
</html>

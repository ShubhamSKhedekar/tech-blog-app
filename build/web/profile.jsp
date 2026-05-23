<%-- 
    Document   : profile
    Created on : 23-Dec-2023, 1:30:34 AM
    Author     : shubham khedekar
--%>

<%@page import="com.tech.blog.dao.PostDao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.tech.blog.entities.Category"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<%@page import="com.tech.blog.entities.Message"%>
<%@page import="com.tech.blog.entities.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page errorPage="error-page.jsp"  %>

<% 
   User user1 = (User) session.getAttribute("cUser");
   
    if(user1==null){
        response.sendRedirect("login-page.jsp");
    }
%> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User Profile Page</title>
        
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <link href="css/mystyle.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    </head>
    <body>
        
<!--Navbar start-->
    <nav class="navbar navbar-expand-lg navbar-dark p-bg ">
      <div class="container-fluid">
          <a class="navbar-brand" href="index.jsp"> <span class="fa fa-certificate"></span> TechBlog</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
          <ul class="navbar-nav me-auto mb-2 mb-lg-0">
            <li class="nav-item">
              <a class="nav-link active" aria-current="page" href="index.jsp"> <span class="fa fa-home"></span> Home</a>
            </li>

            <li class="nav-item dropdown">
              <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                <span class="fa fa-server"></span> Categories
              </a>
              <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                <li><a class="dropdown-item" href="#">Action</a></li>
                <li><a class="dropdown-item" href="#">Another action</a></li>
                <li><hr class="dropdown-divider"></li>
                <li><a class="dropdown-item" href="#">Something else here</a></li>
              </ul>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#"> <span class="	fa fa-id-card-o"></span> Contacts</a>
            </li>  
            <li class="nav-item">
                <a class="nav-link" href="#" data-bs-toggle="modal" data-bs-target="#createBlogModal"> 
                    <span class="fa fa-hashtag"></span>Create Blog</a>
            </li>  
        </ul>

        <ul class="navbar-nav ">
            <li class="nav-item">
            <a class="nav-link text-white" href="#!" data-bs-toggle="modal" data-bs-target="#profileModal"> 
                <span class="fa fa-user-circle"></span> 
                <b><%= user1.getName() %></b> 
            </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="LogoutServlet"> <span class="fa fa-sign-out"></span> Logout</a>
            </li>
        </ul>           
        </div>
      </div>
    </nav>
<!--    Navbar end-->   

<!--Display Success Message of profile updation after editing profile details-->
        <%
            Message msg = (Message) session.getAttribute("msg");
            if(msg!=null){
            %>
                <div class="text-center container my-2 ">
                    <div class="row">
                        <div class="col-md-6 offset-md-3 alert <%= msg.getCssClass() %>" role="alert">
                             <%= msg.getContent() %>
                        </div>
                    </div>
                   
                </div>
            <%
                //this will delete msg attribute
                session.removeAttribute("msg");
            }
        %>
        
        
<!--Modal used to create Blog, after clicking Create Blog-->
<!--Start-->
<div class="modal fade" id="createBlogModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header d-flex flex-column text-center">
        <h5 class="modal-title container" id="exampleModalLabel">Create Blog Post</h5>
        <h7 class="container" id="exampleModalLabe2">Enter Blog details carefully</h7>
      </div>
      <div class="modal-body">
          <form action="AddPostServlet" method="POST" id="add-post-form">
            <div>
                <select class="form-select form-select-md mb-3" aria-label=".form-select-md example" name="cId">
                <option selected disabled>---Select Category---</option>
                <% 
                    PostDao pDao = new PostDao(ConnectionProvider.getConnection());
                    //Will get all categories in list - diplsy them with for loop
                    ArrayList <Category> list  = pDao.getAllCategories();
                    for(Category cat : list){
                    %>
                        <option value="<%= cat.getcId() %>"><%= cat.getcName() %></option>
                    <%
                    
                    }
                %>              
<!--                <option value="2">Two</option>
                <option value="3">Three</option>-->
                </select>
            </div>
            <div class="mb-3">
              <label for="exampleFormControlInput1" class="form-label">Title</label>
              <input type="text" class="form-control" id="exampleFormControlInput1" placeholder="Enter Post Title..."
                     name="pTitle">
            </div>
            <div class="mb-3">
              <label for="exampleFormControlTextarea1" class="form-label">Blog Brief</label>
              <textarea class="form-control" id="exampleFormControlTextarea1" rows="3" placeholder="Enter your content..." 
                        name="pContent"></textarea>
            </div>
             <div class="mb-3">
              <label for="exampleFormControlTextarea2" class="form-label">Program Code</label>
              <textarea class="form-control" id="exampleFormControlTextarea2" rows="5" placeholder="Enter your code (if any)"
                        name="pCode"></textarea>
            </div>
            <div class="mb-3">
              <label for="exampleFormControlInput3" class="form-label">Select Blog Image</label>
              <input type="file" class="form-control" id="exampleFormControlInput3" name="pFile">
            </div>
            <div class="mb-1 text-center">
                <button class="btn btn-outline-success" type="submit">Post</button>
            </div>
          </form>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Discard</button>
        <button type="button" class="btn btn-primary">Post Blog</button>
      </div>
    </div>
  </div>
</div>
<!--End-->
        
            
<!--    Modal after clicking User Icon-->
<!--    Modal User Profile -->
<!--start-->
    <div class="modal fade" id="profileModal" tabindex="-1" aria-labelledby="exampleModalLabe3" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header p-bg text-white d-flex flex-column">
            <h5 class="modal-title " id="exampleModalLabe3">TechBlog</h5>
            <br>
            <div class="container text-center">
                <img src="pics/<%= user1.getProfile() %>" alt="Profile-Picture" class="img-thumbnail" 
                     style="height: 150px; border-radius: 150px ;"/>
                <br>
                <div class="form-group fw-bolder text-decoration-underline"><%= user1.getName() %></div>   
                
            </div>
          </div>
            
<!--            Display user details-->                
        <div class="modal-body" style="padding: 0px 50px;">              
            <div id="user-profile">
                <table class="table table-hover">              
                  <tbody>
                    <tr>
                      <th>Id:</th>
                      <td> <%= user1.getId() %>  </td>
                    </tr>
                    <tr>
                      <th>Email:</th>
                      <td><%= user1.getEmail() %></td>
                    </tr>
                    <tr>
                      <th>Gender:</th>
                      <td><%= user1.getGender() %></td>
                    </tr>
                    <tr>
                      <th>About:</th>
                      <td><%= user1.getAbout() %></td>
                    </tr>
                    <tr>
                      <th>SignUp Date:</th>
                      <td><%= user1.getDate() %> </td>
                    </tr>
                  </tbody>
                </table>
            </div>
                    
<!--            User Profile Edit-->
            <div id="user-profile-edit" class="input-group" style="display: none;">
<!--                enctype is used to indicate this form content data like images/videos/text etc.-->
                <form action="EditServlet" method="post" enctype="multipart/form-data" >
                <div class="container text-center fw-light my-1">Please edit carefully!</div>
                <table class="table table-hover">              
                  <tbody>
                    <tr>   
                      <th>Id:</th>
                      <td> <%= user1.getId() %>  </td>
                    </tr>
                    <tr>
                      <th>Email:</th>   
                      <td><input type="email" class="form-control" name="uEditEmail" value="<%= user1.getEmail() %>"></td>
                    </tr>
                    <tr>
                      <th>Name:</th>   
                      <td><input type="text" class="form-control" name="uEditName" value="<%= user1.getName() %>"></td>
                    </tr>
                    <tr>
                      <th>Password</th>   
                      <td><input type="text" class="form-control" name="uEditPswd" value="<%= user1.getPassword() %>"></td>
                    </tr>
                    <tr>
                      <th>Gender:</th>
                      <td><%= user1.getGender() %></td>
                    </tr>
                    <tr>
                      <th>About:</th>                     
                      <td><textarea class="form-control" id="exampleFormControlTextarea3" rows="3" 
                                    name="uEditAbout"><%= user1.getAbout() %></textarea></td>
                    </tr>
                    <tr>
                      <th>SignUp Date:</th>
                      <td><%= user1.getDate() %> </td>
                    </tr>
                    <tr>
                      <th>Profile Picture:</th>
                      <td><input type="file" class="form-control" name="uEditProfile"></td>
                    </tr>
                  </tbody>
                </table>
               
                <div class="container text-center m-2">
                    <button class="btn btn-outline-success" type="submit">Save</button>
                </div>
                </form>
            </div>        
        </div>
                    
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
          <button type="button" class="btn btn-primary" id="editProfile-btn">Edit Profile Details</button>
        </div>
        </div>
      </div>
    </div>    
<!--End-->
     
          
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js" integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js" integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF" crossorigin="anonymous"></script>
    <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
    
<!--Jquery for editing user profile details-->
    <script>
        //ajax-jquery
        //check whether jquery ajax is working or not 
        $(document).ready(function(){
          //alert("Documet ready");
          let editProfile = false;
          $("#editProfile-btn").click( function(){
              editProfile=!editProfile;
              if(editProfile==true){
                  
                  $("#user-profile-edit").show();
                  $("#user-profile").hide();
                  $(this).text("Back");
              }
              else{
                  $("#user-profile-edit").hide();
                  $("#user-profile").show();
                  $(this).text("Edit Profile Details");
              }
          })
        });   
        
    </script>
    
    <!--my javascript file-->
    <script src="Js/myjs.js" type="text/javascript"></script>
    
    <!--Jquery for Blog Posts-->
    <script>
    $(document).ready(function(e){
        //alert("Document loaded!");
        
        $("#add-post-form").on("submit", function(event){
            //this will prevent #add-post-form from submitting to AddPostServlet directly
            event.preventDefault();
            
            let formData = new FormData(this);
            console.log(formData);
            
            $.ajax({
                url: "AddPostServlet",
                type:"POST",
                data: formData,
                success: function(data, textStatus, jqXHR){
                    //success 
                    //console.log(data);
                    if(data.trim()===("Success") ){
                        console.log("Success");
                          
                    }
                    else{
                        console.log("Error");
                    }
                    
                },
                error: function(jqXHR, textStatus, errorThrown){
                    //error
                    console.log("Error");
                },
                processData: false,
                contentType: false
                //when we set contentType as false - it signals (servlet to which ajax calls)
                //to not know about content being dent to it - servlet does not know whether its html/text/images etc
                //therfore we MultipartConfig annotations for that servlet
                //Otherwise it will not success
            });
        });
    
    });
    </script>
    
    </body>
</html>

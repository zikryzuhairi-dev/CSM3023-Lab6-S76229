<%-- 
    Document   : main
    Created on : 13 May 2026, 9:30:35 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Main Dashboard</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f4f9;}
            .welcome-box { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 50%; }
        </style>
    </head>
    <body>
        <div class="welcome-box">
            <h1 style="color: #007BFF;">Welcome to the System!</h1>
            
            <h3>Hello, <%= session.getAttribute("fName") %> <%= session.getAttribute("lName") %></h3>
            <p>Your Username is: <b><%= session.getAttribute("loggedInUser") %></b></p>
            
            <hr>
            <p style="color: #555;"><i>You have successfully logged in.</i></p>
        </div>
    </body>
</html>
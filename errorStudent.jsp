<%-- 
    Document   : errorStudent.jsp
    Created on : 13 May 2026, 9:06:54 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Define this as an error page --%>
<%@page isErrorPage="true" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Error!</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #ffe6e6; }
            .error-box { border: 2px solid red; padding: 20px; background: white; }
        </style>
    </head>
    <body>
        <div class="error-box">
            <h2 style="color: red;">An Error Occurred!</h2>
            <p><b>Error Message:</b> <%= exception.getMessage() %></p>
            <br>
            <a href="insertStudent.jsp">Back to Registration Form</a>
        </div>
    </body>
</html>
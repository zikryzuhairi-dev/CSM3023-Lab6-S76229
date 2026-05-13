<%-- 
    Document   : login
    Created on : 13 May 2026, 9:29:46 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Login System</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: inline-block; width: 100px; font-weight: bold; }
            .error { color: red; font-weight: bold; margin-bottom: 15px; }
        </style>
    </head>
    <body>
        <h2>System Login</h2>
        
        <%-- Tangkap mesej error jika doLogin.jsp hantar ralat ke page ni --%>
        <%
            String errorMsg = request.getParameter("error");
            if (errorMsg != null && errorMsg.equals("invalid")) {
                out.println("<div class='error'>Invalid username or password..!</div>");
            }
        %>

        <form action="doLogin.jsp" method="POST">
            <div class="form-group">
                <label>Username:</label>
                <input type="text" name="username" required>
            </div>
            <div class="form-group">
                <label>Password:</label>
                <input type="password" name="password" required>
            </div>
            <input type="submit" value="Login">
        </form>
        <br>
        <a href="insertUser.html">Create a new account</a>
    </body>
</html>
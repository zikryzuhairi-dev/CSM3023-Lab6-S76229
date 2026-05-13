<%-- 
    Document   : registerMarathon
    Created on : 13 May 2026, 9:21:52 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Marathon Registration</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: inline-block; width: 100px; font-weight: bold; }
        </style>
    </head>
    <body>
        <h2>Register for Annual Marathon</h2>
        <form action="processMarathon.jsp" method="POST">
            <div class="form-group">
                <label>IC No:</label>
                <input type="text" name="icno" required>
            </div>
            <div class="form-group">
                <label>Name:</label>
                <input type="text" name="name" required>
            </div>
            <div class="form-group">
                <label>Category:</label>
                <select name="category">
                    <option value="5KM Fun Run">5KM Fun Run</option>
                    <option value="10KM Sprint">10KM Sprint</option>
                    <option value="21KM Half Marathon">21KM Half Marathon</option>
                </select>
            </div>
            <input type="submit" value="Register Now">
        </form>
    </body>
</html>
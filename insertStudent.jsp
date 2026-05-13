<%-- 
    Document   : insertStudent.jsp
    Created on : 13 May 2026, 9:07:23 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Student Registration</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: inline-block; width: 120px; font-weight: bold; }
        </style>
    </head>
    <body>
        <h2>Register New Student</h2>
        <p><i>Note: Student ID must start with capital letters followed by numbers (e.g., UK1234)</i></p>
        
        <form action="processStudent.jsp" method="POST">
            <div class="form-group">
                <label>Student ID:</label>
                <input type="text" name="stuid" required>
            </div>
            <div class="form-group">
                <label>Name:</label>
                <input type="text" name="stuname" required>
            </div>
            <div class="form-group">
                <label>Program:</label>
                <select name="stuprogram">
                    <option value="BSc Computer Science">BSc Computer Science</option>
                    <option value="BSc Software Engineering">BSc Software Engineering</option>
                    <option value="BSc Information Tech">BSc Information Tech</option>
                </select>
            </div>
            
            <input type="submit" value="Submit">
            <input type="reset" value="Cancel">
        </form>
    </body>
</html>
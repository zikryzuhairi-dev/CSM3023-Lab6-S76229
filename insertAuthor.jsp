<%-- 
    Document   : insertAuthor
    Created on : 13 May 2026, 8:50:17 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Insert Author</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: inline-block; width: 100px; }
        </style>
    </head>
    <body>
        <h2>Author Registration</h2>
        <form action="processAuthor.jsp" method="POST">
            <div class="form-group">
                <label>Author No:</label>
                <input type="text" name="authno" required>
            </div>
            <div class="form-group">
                <label>Name:</label>
                <input type="text" name="name" required>
            </div>
            <div class="form-group">
                <label>Address:</label>
                <input type="text" name="address" required>
            </div>
            <div class="form-group">
                <label>City:</label>
                <input type="text" name="city" required>
            </div>
            <div class="form-group">
                <label>State:</label>
                <input type="text" name="state" required>
            </div>
            <div class="form-group">
                <label>Zip:</label>
                <select name="zip">
                    <option value="21030">21030 (Kuala Nerus)</option>
                    <option value="20000">20000 (Kuala Terengganu)</option>
                    <option value="80000">80000 (Johor Bahru)</option>
                    <option value="50000">50000 (Kuala Lumpur)</option>
                </select>
            </div>
            
            <input type="submit" value="Submit">
            <input type="reset" value="Cancel">
        </form>
    </body>
</html>
<%-- 
    Document   : processUser
    Created on : 13 May 2026, 9:29:19 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Processing Registration...</title>
    </head>
    <body style="font-family: Arial, sans-serif; margin: 40px;">
        <%
            String uname = request.getParameter("username");
            String pass = request.getParameter("password");
            String fname = request.getParameter("firstname");
            String lname = request.getParameter("lastname");
            
            String url = "jdbc:mysql://localhost:3306/CSA3023";
            String dbUser = "root";
            String dbPass = "admin"; 
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(url, dbUser, dbPass);
                
                String sql = "INSERT INTO userprofile (username, password, firstname, lastname) VALUES (?, ?, ?, ?)";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, uname);
                pstmt.setString(2, pass);
                pstmt.setString(3, fname);
                pstmt.setString(4, lname);
                
                int result = pstmt.executeUpdate();
                if(result > 0) {
                    out.println("<h2 style='color:green;'>Registration Successful!</h2>");
                    out.println("<p>You can now login with your new account.</p>");
                    out.println("<a href='login.jsp'>Go to Login Page</a>");
                }
                conn.close();
            } catch(Exception e) {
                out.println("<h2 style='color:red;'>Registration Failed</h2>");
                out.println("<p>Error: " + e.getMessage() + "</p>");
                out.println("<a href='insertUser.html'>Try Again</a>");
            }
        %>
    </body>
</html>

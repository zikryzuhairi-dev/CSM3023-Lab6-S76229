<%-- 
    Document   : processStudent
    Created on : 13 May 2026, 9:08:52 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%-- Define where to go if an error/exception occurs --%>
<%@page errorPage="errorStudent.jsp" %>

<%-- Use JSP Action Tag to map form data to the Student Bean --%>
<jsp:useBean id="studentObj" class="lab6.com.Student" scope="page" />
<jsp:setProperty name="studentObj" property="*" />

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Process Student</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .success { color: green; font-weight: bold; }
        </style>
    </head>
    <body>
        <h2>Processing Student Data...</h2>
        
        <%
            String url = "jdbc:mysql://localhost:3306/CSA3023";
            String user = "root";
            String password = "admin"; 
            
            Connection conn = null;
            PreparedStatement pstmt = null;

            try {
                // Load MySQL Driver
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, user, password);
                
                // Prepare SQL to insert student record (address set to NULL as per form fields)
                String sql = "INSERT INTO student (stuid, stuname, stuprogram, address) VALUES (?, ?, ?, NULL)";
                pstmt = conn.prepareStatement(sql);
                
                pstmt.setString(1, studentObj.getStuid());
                pstmt.setString(2, studentObj.getStuname());
                pstmt.setString(3, studentObj.getStuprogram());
                
                int rowsAffected = pstmt.executeUpdate();
                
                if (rowsAffected > 0) {
                    out.println("<p class='success'>Record Saved Successfully!</p>");
                    out.println("<p>Student ID: " + studentObj.getStuid() + "</p>");
                    out.println("<p>Name: " + studentObj.getStuname() + "</p>");
                    out.println("<p>Program: " + studentObj.getStuprogram() + "</p>");
                    out.println("<br><a href='insertStudent.jsp'>Register another student</a>");
                }
                
            } finally {
                if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
            }
        %>
    </body>
</html>
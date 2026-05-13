<%-- 
    Document   : processAuthor
    Created on : 13 May 2026, 8:51:41 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%-- JSP Standard Actions to create the Bean and set all properties from the form --%>
<jsp:useBean id="authorObj" class="lab6.com.Author" scope="page" />
<jsp:setProperty name="authorObj" property="*" />

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Process Author</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .success { color: green; font-weight: bold; }
            .error { color: red; font-weight: bold; }
        </style>
    </head>
    <body>
        <h2>Processing Author Registration...</h2>
        
        <%
            String url = "jdbc:mysql://localhost:3306/CSA3023";
            String user = "root";
            String password = "admin"; 
            
            Connection conn = null;
            PreparedStatement pstmt = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, user, password);
                
                // Prepare SQL Statement
                String sql = "INSERT INTO Author (authno, name, address, city, state, zip) VALUES (?, ?, ?, ?, ?, ?)";
                pstmt = conn.prepareStatement(sql);
                
                pstmt.setString(1, authorObj.getAuthno());
                pstmt.setString(2, authorObj.getName());
                pstmt.setString(3, authorObj.getAddress());
                pstmt.setString(4, authorObj.getCity());
                pstmt.setString(5, authorObj.getState());
                pstmt.setString(6, authorObj.getZip());
                
                int rowsAffected = pstmt.executeUpdate();
                
                if (rowsAffected > 0) {
                    out.println("<p class='success'>Success! Author " + authorObj.getName() + " has been registered into the database.</p>");
                    out.println("<a href='insertAuthor.jsp'>Register another author</a>");
                }
                
            } catch (Exception e) {
                out.println("<p class='error'>Transaction Failed: " + e.getMessage() + "</p>");
            } finally {
                if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
            }
        %>
    </body>
</html>
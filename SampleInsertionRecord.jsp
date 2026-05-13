<%-- 
    Document   : SampleInsertionRecord
    Created on : 13 May 2026, 8:42:04 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- JSP Page Directive untuk import Java SQL API --%>
<%@page import="java.sql.*"%> 

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lab 6 Task 1</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .success { color: green; font-weight: bold; }
            .error { color: red; font-weight: bold; }
            .steps-box { background-color: #f9f9f9; padding: 15px; border-left: 5px solid #007BFF; margin-top: 20px; }
        </style>
    </head>
    <body>
        <h1>Lab 6 Task 1 Sample Insertion records into MySQL through JSP's page.</h1>

        <%
            String url = "jdbc:mysql://localhost:3306/CSA3023"; 
            String user = "root";
            String password = "admin";
            
            Connection conn = null;
            PreparedStatement pstmt = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                
                conn = DriverManager.getConnection(url, user, password);
                
                String sql = "INSERT INTO FirstTable (message) VALUES (?)";
                pstmt = conn.prepareStatement(sql);
                
                pstmt.setString(1, "Welcome to access MySQL database with JSP...!");
                
                int rowsInserted = pstmt.executeUpdate();
                
                if (rowsInserted > 0) {
                    out.println("<p class='success'>Acknowledge: Record successfully inserted into MySQL Database!</p>");
                    out.println("<p>Inserted Message: <i>\"Welcome to access MySQL database with JSP...!\"</i></p>");
                }
                
            } catch (ClassNotFoundException e) {
                out.println("<p class='error'>Driver Error: MySQL Connector/J library not found. Please add it to your project libraries.</p>");
            } catch (SQLException e) {
                out.println("<p class='error'>Database Error: " + e.getMessage() + "</p>");
            } finally {
                if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
            }
        %>

        <div class="steps-box">
            <h3>Steps to Connect MySQL Database with JSP:</h3>
            <ol>
                <li><b>Import SQL Package:</b> Use <code>&lt;%@page import="java.sql.*"%&gt;</code> directive at the top of the page.</li>
                <li><b>Load Driver:</b> Register the JDBC driver using <code>Class.forName("com.mysql.cj.jdbc.Driver")</code>.</li>
                <li><b>Establish Connection:</b> Open a connection using <code>DriverManager.getConnection(url, username, password)</code>.</li>
                <li><b>Create Statement:</b> Prepare the SQL statement using <code>conn.prepareStatement(sqlString)</code>.</li>
                <li><b>Execute Query:</b> Call <code>executeUpdate()</code> to push data insertion to the database.</li>
                <li><b>Close Resources:</b> Properly close the <code>PreparedStatement</code> and <code>Connection</code> objects.</li>
            </ol>
        </div>
    </body>
</html>
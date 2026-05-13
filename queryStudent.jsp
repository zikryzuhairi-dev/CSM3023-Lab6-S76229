<%-- 
    Document   : queryStudent
    Created on : 13 May 2026, 9:16:36 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%-- Use JSP page directive to include Java SQL API --%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <%-- Rename title as Lab 6 Task 4 --%>
        <title>Lab 6 Task 4</title>
        
        <%-- Enhance the CSS for the table --%>
        <style>
            body { 
                font-family: Arial, sans-serif; 
                margin: 40px; 
            }
            table {
                width: 80%;
                border-collapse: collapse;
                margin-top: 20px;
            }
            th, td {
                border: 1px solid #dddddd;
                text-align: left;
                padding: 12px;
            }
            th {
                background-color: #007BFF;
                color: white;
            }
            tr:nth-child(even) {
                background-color: #f2f2f2;
            }
        </style>
    </head>
    <body>
        <%-- Rename h1 as Lab 6 Task 4: Retrieving record via JSP Page --%>
        <h1>Lab 6 Task 4: Retrieving record via JSP Page</h1>
        
        <table>
            <tr>
                <th>Student ID</th>
                <th>Student Name</th>
                <th>Program</th>
            </tr>

            <%
                String url = "jdbc:mysql://localhost:3306/CSA3023";
                String user = "root";
                String password = "admin"; 

                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    conn = DriverManager.getConnection(url, user, password);

                    stmt = conn.createStatement();

                    String sql = "SELECT * FROM student";
                    rs = stmt.executeQuery(sql);

                    while (rs.next()) {
                        out.println("<tr>");
                        out.println("<td>" + rs.getString("stuid") + "</td>");
                        out.println("<td>" + rs.getString("stuname") + "</td>");
                        out.println("<td>" + rs.getString("stuprogram") + "</td>");
                        out.println("</tr>");
                    }

                } catch (Exception e) {
                    out.println("<tr><td colspan='3' style='color:red;'>Error retrieving data: " + e.getMessage() + "</td></tr>");
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                    if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
                    if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
                }
            %>
        </table>
    </body>
</html>
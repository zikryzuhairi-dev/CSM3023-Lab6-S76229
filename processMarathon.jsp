<%-- 
    Document   : processMarathon
    Created on : 13 May 2026, 9:22:11 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="lab6.com.MarathonDAO"%>

<jsp:useBean id="marathonObj" class="lab6.com.Marathon" scope="page" />
<jsp:setProperty name="marathonObj" property="*" />

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Processing Registration...</title>
    </head>
    <body style="font-family: Arial, sans-serif; margin: 40px;">
        <h2>Registration Status</h2>
        <%
            try {
                MarathonDAO dao = new MarathonDAO();
                boolean success = dao.insertMarathon(marathonObj);
                
                if (success) {
                    out.println("<p style='color: green; font-weight: bold;'>Success! Your registration for " + marathonObj.getCategory() + " has been confirmed.</p>");
                } else {
                    out.println("<p style='color: red;'>Failed to register. Please try again.</p>");
                }
            } catch (Exception e) {
                out.println("<p style='color: red;'>Error: " + e.getMessage() + "</p>");
            }
        %>
        <br>
        <a href="registerMarathon.jsp">Back to Registration Form</a>
    </body>
</html>
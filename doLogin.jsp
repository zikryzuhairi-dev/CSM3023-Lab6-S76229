<%-- 
    Document   : doLogin
    Created on : 13 May 2026, 9:30:09 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
    String uname = request.getParameter("username");
    String pass = request.getParameter("password");
    
    String url = "jdbc:mysql://localhost:3306/CSA3023";
    String dbUser = "root";
    String dbPass = "admin"; 
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(url, dbUser, dbPass);
        
        // Cek database matching username dan password
        String sql = "SELECT * FROM userprofile WHERE username=? AND password=?";
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, uname);
        pstmt.setString(2, pass);
        
        ResultSet rs = pstmt.executeQuery();
        
        if(rs.next()) {
            // Jika wujud (berjaya), simpan data dalam session variable
            session.setAttribute("loggedInUser", rs.getString("username"));
            session.setAttribute("fName", rs.getString("firstname"));
            session.setAttribute("lName", rs.getString("lastname"));
            
            // Redirect ke main.jsp
            response.sendRedirect("main.jsp");
        } else {
            // Jika gagal, redirect ke login.jsp beserta kod error
            response.sendRedirect("login.jsp?error=invalid");
        }
        
        rs.close();
        pstmt.close();
        conn.close();
        
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
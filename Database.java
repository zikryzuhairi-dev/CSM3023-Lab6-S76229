/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;

/**
 *
 * @author USER
 */

import java.sql.*;

public class Database {
    private Connection connection;

    // Method untuk buka connection
    public Connection getConnection() throws Exception {
        String url = "jdbc:mysql://localhost:3306/CSA3023";
        String user = "root";
        String password = "admin"; 
        
        Class.forName("com.mysql.cj.jdbc.Driver");
        connection = DriverManager.getConnection(url, user, password);
        return connection;
    }

    // Method untuk tutup connection
    public void closeConnection() {
        try {
            if (connection != null) {
                connection.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
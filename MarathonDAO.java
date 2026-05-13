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

public class MarathonDAO {
    
    // Method untuk perform SQL transaction
    public boolean insertMarathon(Marathon m) throws Exception {
        Database db = new Database();
        Connection conn = db.getConnection();
        boolean isSuccess = false;
        
        try {
            String sql = "INSERT INTO marathon (icno, name, category) VALUES (?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, m.getIcno());
            ps.setString(2, m.getName());
            ps.setString(3, m.getCategory());
            
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected > 0) {
                isSuccess = true;
            }
        } finally {
            db.closeConnection(); // Panggil method closeConnection() dari Database class
        }
        
        return isSuccess;
    }
}

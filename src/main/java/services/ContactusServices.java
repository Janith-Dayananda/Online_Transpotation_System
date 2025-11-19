package services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import Connection.DBConnection;
import model.Contactus;

public class ContactusServices {

    
    private static ContactusServices instance;

    
    private ContactusServices() {
    }

    // Public static method to access the singleton instance
    public static ContactusServices getInstance() {
        if (instance == null) {
            synchronized (ContactusServices.class) {
                if (instance == null) {
                    instance = new ContactusServices();
                }
            }
        }
        return instance;
    }

    // Add message
    public void addMsg(Contactus cs) {
        String query = "INSERT INTO Contact (email, name, date, msg) VALUES (?, ?, ?, ?)";
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setString(1, cs.getEmail());
            pstmt.setString(2, cs.getName());
            pstmt.setDate(3, cs.getDate());
            pstmt.setString(4, cs.getMsg());
            pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
            
        }
    }

    // Get one message by email
    public Contactus getone(Contactus us) {
        String query = "SELECT * FROM Contact WHERE email = ?";
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setString(1, us.getEmail());
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                us.setName(rs.getString("name"));
                us.setEmail(rs.getString("email"));
                us.setMsg(rs.getString("msg"));
                us.setDate(rs.getDate("date"));
                return us;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // Update message
    public void update(Contactus cs) {
        String query = "UPDATE Contact SET name = ?, date = ?, msg = ? WHERE email = ?";
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setString(1, cs.getName());
            pstmt.setDate(2, cs.getDate());
            pstmt.setString(3, cs.getMsg());
            pstmt.setString(4, cs.getEmail());
            pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Delete message
    public void delete(Contactus cs) {
        String query = "DELETE FROM Contact WHERE email = ?";
        try (Connection con = DBConnection.getInstance().getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setString(1, cs.getEmail());
            pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
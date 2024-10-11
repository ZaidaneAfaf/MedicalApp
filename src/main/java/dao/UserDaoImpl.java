package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import metier.entities.User;

public class UserDaoImpl {
    private Connection connection;

    public UserDaoImpl() {
        this.connection = SingletonConnection.getConnection();
    }

    // Method to add a new patient
    public boolean addPatient(User user) {
        String sql = "INSERT INTO patients (username, password, email, first_name, last_name, phone_number) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword()); // Consider hashing the password before saving
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getFirstName());
            ps.setString(5, user.getLastName());
            ps.setString(6, user.getPhoneNumber());
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Method to verify user credentials by checking all tables
    public User verifyUser(String username, String password) {
        // Check patient table first
        String sqlPatient = "SELECT * FROM patients WHERE username = ? AND password = ?";
        String sqlDoctor = "SELECT * FROM doctors WHERE username = ? AND password = ?";
        String sqlAdmin = "SELECT * FROM admins WHERE username = ? AND password = ?";

        try {
            // Check patient table
            try (PreparedStatement ps = connection.prepareStatement(sqlPatient)) {
                ps.setString(1, username);
                ps.setString(2, password);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        User user = new User();
                        user.setId(rs.getInt("id"));
                        user.setUsername(rs.getString("username"));
                        return user;
                    }
                }
            }

            // Check doctor table
            try (PreparedStatement ps = connection.prepareStatement(sqlDoctor)) {
                ps.setString(1, username);
                ps.setString(2, password);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        User user = new User();
                        user.setId(rs.getInt("id"));
                        user.setUsername(rs.getString("username"));
                        return user;
                    }
                }
            }

            // Check admin table
            try (PreparedStatement ps = connection.prepareStatement(sqlAdmin)) {
                ps.setString(1, username);
                ps.setString(2, password);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        User user = new User();
                        user.setId(rs.getInt("id"));
                        user.setUsername(rs.getString("username"));
                        return user;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null; // Return null if no user is found in any table
    }

    // Helper methods to check if user exists in the respective table
    public boolean isPatient(User user) {
        String sql = "SELECT * FROM patients WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, user.getId());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean isDoctor(User user) {
        String sql = "SELECT * FROM doctors WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, user.getId());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean isAdmin(User user) {
        String sql = "SELECT * FROM admins WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, user.getId());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}

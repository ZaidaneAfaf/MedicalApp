package dao;

import metier.entities.User;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDaoImpl {
    private Connection connection;

    public UserDaoImpl() {
        this.connection = SingletonConnection.getConnection();
    }

    // Method to add a new patient
    public boolean addPatient(User user) {
        String sql = "INSERT INTO patient (cin, nom, prenom, date_naissance, mail, telephone, mot_de_passe) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, user.getCin());
            ps.setString(2, user.getFirstName());
            ps.setString(3, user.getLastName());
            ps.setString(4, user.getDateOfBirth());
            ps.setString(5, user.getEmail());
            ps.setString(6, user.getPhoneNumber());
            ps.setString(7, user.getPassword());  // Consider hashing the password before saving
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean addConsultationRequest(int idPatient, int idService, String status, boolean mutuelle) {
        String sql = "INSERT INTO demande_consultation (id_patient, id_service, date_demande, statut, mutuelle) VALUES (?, ?, NOW(), ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, idPatient);
            ps.setInt(2, idService);
            ps.setString(3, status);
            ps.setBoolean(4, mutuelle);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    // Method to verify user credentials by checking all tables (using CIN)
    public User verifyUser(String cin, String password) {
        // Check patient table first
        String sqlPatient = "SELECT * FROM patient WHERE cin = ? AND mot_de_passe = ?";
        String sqlDoctor = "SELECT * FROM medecin WHERE cin = ? AND mot_de_passe = ?";
        String sqlAdmin = "SELECT * FROM administrateur WHERE cin = ? AND mot_de_passe = ?";

        try {
            // Check patient table
            try (PreparedStatement ps = connection.prepareStatement(sqlPatient)) {
                ps.setString(1, cin);
                ps.setString(2, password);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        User user = new User();
                        user.setId(rs.getInt("id"));
                        user.setFirstName(rs.getString("nom"));
                        user.setLastName(rs.getString("prenom"));
                        user.setCin(rs.getString("cin"));
                        return user;
                    }
                }
            }

            // Check doctor table
            try (PreparedStatement ps = connection.prepareStatement(sqlDoctor)) {
                ps.setString(1, cin);
                ps.setString(2, password);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        User user = new User();
                        user.setId(rs.getInt("id"));
                        user.setFirstName(rs.getString("nom"));
                        user.setLastName(rs.getString("prenom"));
                        user.setCin(rs.getString("cin"));
                        return user;
                    }
                }
            }

            // Check admin table
            try (PreparedStatement ps = connection.prepareStatement(sqlAdmin)) {
                ps.setString(1, cin);
                ps.setString(2, password);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        User user = new User();
                        user.setId(rs.getInt("id"));
                        user.setFirstName(rs.getString("nom"));
                        user.setLastName(rs.getString("prenom"));
                        user.setCin(rs.getString("cin"));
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
        String sql = "SELECT * FROM patient WHERE cin = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, user.getCin());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next(); // If the result set has data, the user is a patient
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean isDoctor(User user) {
        String sql = "SELECT * FROM medecin WHERE cin = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, user.getCin());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next(); // If the result set has data, the user is a doctor
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean isAdmin(User user) {
        String sql = "SELECT * FROM administrateur WHERE cin = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, user.getCin());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next(); // If the result set has data, the user is an admin
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}

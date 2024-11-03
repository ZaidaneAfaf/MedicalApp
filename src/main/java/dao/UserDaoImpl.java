package dao;

import metier.entities.User;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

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

    public boolean doesPatientExist(int patientId) {
        String sql = "SELECT COUNT(*) FROM patient WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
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
    public int getServiceIdByUserId(int userId) throws SQLException {
        int serviceId = 0;
        String query = "SELECT id_service FROM medecin WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                serviceId = rs.getInt("id_service");
            }
        }
        return serviceId;
    }



    // Method to verify user credentials by checking all tables (using CIN)
    public User verifyUser(String cin, String password) throws SQLException {
        User user = verifyUserInTable(cin, password, "administrateur", "nom", "prenom", "mot_de_passe");
        if (user != null) return user;

        user = verifyUserInTable(cin, password, "patient", "nom", "prenom", "mot_de_passe");
        if (user != null) return user;

        user = verifyUserInTable(cin, password, "medecin", "nom", "prenom", "mot_de_passe");
        return user;
    }

    private User verifyUserInTable(String cin, String password, String tableName, String firstNameColumn, String lastNameColumn, String passwordColumn) {
        String sql = "SELECT * FROM " + tableName + " WHERE cin = ? AND " + passwordColumn + " = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, cin);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setFirstName(rs.getString(firstNameColumn));
                    user.setLastName(rs.getString(lastNameColumn));
                    user.setCin(rs.getString("cin"));
                    return user;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Helper methods to check if user exists in the respective table
    public boolean isPatient(User user) {
        return checkUserInTable(user, "patient");
    }

    public boolean isDoctor(User user) {
        return checkUserInTable(user, "medecin");
    }

    public boolean isAdmin(User user) {
        return checkUserInTable(user, "administrateur");
    }

    private boolean checkUserInTable(User user, String tableName) {
        String sql = "SELECT * FROM " + tableName + " WHERE cin = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, user.getCin());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next(); // If the result set has data, the user is in the specified table
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<User> getAllDoctors() {
        List<User> doctors = new ArrayList<>();
        String sql = "SELECT * FROM medecin"; // Query to select all doctors

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                User doctor = new User();
                doctor.setId(rs.getInt("id"));
                doctor.setFirstName(rs.getString("nom")); // Set 'nom' as first name
                doctor.setLastName(rs.getString("prenom")); // Set 'prenom' as last name
                doctor.setEmail(rs.getString("email"));
                doctor.setPhoneNumber(rs.getString("telephone"));
                // If needed, you can also retrieve and set `id_service` field

                doctors.add(doctor);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return doctors;
    }


}

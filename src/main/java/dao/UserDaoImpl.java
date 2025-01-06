package dao;

import metier.entities.User;
import java.sql.Types;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class UserDaoImpl implements UserDao{
    private Connection connection;

    public UserDaoImpl() {
        this.connection = SingletonConnection.getConnection();
    }

    // Method to add a new patient
    public boolean addPatient(User user) {
        String sql = "INSERT INTO patient (cin, nom, prenom, date_naissance, mail, telephone, mot_de_passe, sexe, image) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, user.getCin());
            ps.setString(2, user.getFirstName());
            ps.setString(3, user.getLastName());
            ps.setString(4, user.getDateOfBirth());
            ps.setString(5, user.getEmail());
            ps.setString(6, user.getPhoneNumber());
            ps.setString(7, user.getPassword());
            ps.setString(8, user.getSexe());
            ps.setBytes(9, user.getImage()); // Set the image as a byte array
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean addDoctor(String cin, String firstName, String lastName, String email, String phoneNumber, int idService, String password) {
        String sql = "INSERT INTO medecin (cin, nom, prenom, email, telephone, id_service, mot_de_passe) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, cin);
            ps.setString(2, firstName);
            ps.setString(3, lastName);
            ps.setString(4, email);
            ps.setString(5, phoneNumber);
            ps.setInt(6, idService);
            ps.setString(7, password);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public User getDoctorById(int id) {
        String sql = "SELECT * FROM medecin WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User doctor = new User();
                doctor.setId(rs.getInt("id"));
                doctor.setCin(rs.getString("cin"));
                doctor.setFirstName(rs.getString("nom"));
                doctor.setLastName(rs.getString("prenom"));
                doctor.setEmail(rs.getString("email"));
                doctor.setPhoneNumber(rs.getString("telephone"));
                doctor.setPassword(rs.getString("mot_de_passe")); // Fetch password
                doctor.setServiceId(rs.getInt("id_service"));
                return doctor;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public User getPatientById(int id) {
        String sql = "SELECT * FROM patient WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User patient = new User();
                patient.setId(rs.getInt("id"));
                patient.setCin(rs.getString("cin"));
                patient.setFirstName(rs.getString("nom"));
                patient.setLastName(rs.getString("prenom"));
                patient.setEmail(rs.getString("mail"));
                patient.setPhoneNumber(rs.getString("telephone"));
                patient.setPassword(rs.getString("mot_de_passe")); // Fetch password
                patient.setDateOfBirth(rs.getDate("date_naissance").toString());
                patient.setSexe(rs.getString("sexe"));
                patient.setImage(rs.getBytes("image")); // Fetch image
                return patient;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }



    public boolean updateDoctor(int id, String cin, String firstName, String lastName, String email, String phoneNumber, String password, int idService) {
        String sql = "UPDATE medecin SET cin=?, nom=?, prenom=?, email=?, telephone=?, mot_de_passe=?, id_service=? WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, cin);
            ps.setString(2, firstName);
            ps.setString(3, lastName);
            ps.setString(4, email);
            ps.setString(5, phoneNumber);
            ps.setString(6, password); // Updating password
            ps.setInt(7, idService);
            ps.setInt(8, id);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updatePatient(int id, String cin, String firstName, String lastName, String email, String phoneNumber, String password, String dateOfBirth, String sexe, byte[] image) {
        String sql = "UPDATE patient SET cin=?, nom=?, prenom=?, mail=?, telephone=?, mot_de_passe=?, date_naissance=?, sexe=?, image=? WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, cin);
            ps.setString(2, firstName);
            ps.setString(3, lastName);
            ps.setString(4, email);
            ps.setString(5, phoneNumber);
            ps.setString(6, password);
            ps.setString(7, dateOfBirth);
            ps.setString(8, sexe);
            if (image != null && image.length > 0) {
                ps.setBytes(9, image);
            } else {
                ps.setNull(9, Types.BLOB);
            }
            ps.setInt(10, id);
            ps.executeUpdate();
            return true;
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
    

        // Retrieve all doctors
        

        // Retrieve all patients
        public List<User> getAllPatients() {
            List<User> patients = new ArrayList<>();
            String sql = "SELECT id, cin, nom, prenom, mail, telephone FROM patient";
            try (Statement stmt = connection.createStatement();
                 ResultSet rs = stmt.executeQuery(sql)) {
                while (rs.next()) {
                    User patient = new User();
                    patient.setId(rs.getInt("id"));
                    patient.setCin(rs.getString("cin"));
                    patient.setFirstName(rs.getString("nom"));
                    patient.setLastName(rs.getString("prenom"));
                    patient.setEmail(rs.getString("mail"));
                    patient.setPhoneNumber(rs.getString("telephone"));
                    patient.setType("patient"); // Use this to identify type in code, not in DB
                    patients.add(patient);
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
            return patients;
        }

        // Delete account by type
        public boolean deleteAccount(int userId, String type) {
            String sql = type.equals("doctor") ? "DELETE FROM medecin WHERE id=?" : "DELETE FROM patient WHERE id=?";
            try (PreparedStatement ps = connection.prepareStatement(sql)) {
                ps.setInt(1, userId);
                ps.executeUpdate();
                return true;
            } catch (SQLException e) {
                e.printStackTrace();
                return false;
            }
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
    public List<User> getAllDoctorss() {
        List<User> doctors = new ArrayList<>();
        String sql = "SELECT id, cin, nom, prenom, email, telephone FROM medecin";
        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                User doctor = new User();
                doctor.setId(rs.getInt("id"));
                doctor.setCin(rs.getString("cin"));
                doctor.setFirstName(rs.getString("nom"));
                doctor.setLastName(rs.getString("prenom"));
                doctor.setEmail(rs.getString("email"));
                doctor.setPhoneNumber(rs.getString("telephone"));
                doctor.setType("doctor"); // Use this to identify type in code, not in DB
                doctors.add(doctor);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return doctors;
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

    
    public boolean addPatients(String cin, String firstName, String lastName, String email, String phoneNumber, String dateOfBirth, String password) {
        String sql = "INSERT INTO patient (cin, nom, prenom, date_naissance, mail, telephone, mot_de_passe) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, cin);
            ps.setString(2, firstName);
            ps.setString(3, lastName);
            ps.setString(4, dateOfBirth);
            ps.setString(5, email);
            ps.setString(6, phoneNumber);
            ps.setString(7, password);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }



	@Override
	public User getAdminbyId(int id) {
        String sql = "SELECT * FROM administrateur WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User admin = new User();
                admin.setId(rs.getInt("id"));
                admin.setCin(rs.getString("cin"));
                admin.setFirstName(rs.getString("nom"));
                admin.setLastName(rs.getString("prenom"));
                admin.setEmail(rs.getString("email"));
                admin.setPhoneNumber(rs.getString("telephone"));
                admin.setPassword(rs.getString("mot_de_passe"));
                return admin;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    
	}
	




	


}
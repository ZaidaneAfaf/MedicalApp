package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import metier.entities.Medecin;

public class MedecinDaoImpl implements MedecinDao {

    private Connection connection;

    public MedecinDaoImpl() {
        this.connection = SingletonConnection.getConnection(); // Assuming you're using SingletonConnection
    }

    // Method to get all doctors from the 'medecin' table
    public List<Medecin> getAllDoctors() {
        List<Medecin> doctors = new ArrayList<>();
        String sql = "SELECT * FROM medecin";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Medecin doctor = new Medecin();
                doctor.setId(rs.getInt("id"));
                doctor.setNom(rs.getString("nom"));
                doctor.setPrenom(rs.getString("prenom"));
                doctor.setEmail(rs.getString("email"));
                doctor.setTelephone(rs.getString("telephone"));
                doctor.setIdService(rs.getInt("id_service"));  // Assuming this links to a service table

                doctors.add(doctor);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return doctors;
    }
   
    public List<Medecin> getDoctorsByService(int serviceId) {
        List<Medecin> doctors = new ArrayList<>();
        String sql = "SELECT * FROM medecin WHERE id_service = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, serviceId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Medecin doctor = new Medecin();
                doctor.setId(rs.getInt("id"));
                doctor.setNom(rs.getString("nom"));
                doctor.setPrenom(rs.getString("prenom"));
                doctor.setIdService(rs.getInt("id_service")); // Ensure correct service
                doctors.add(doctor);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return doctors;
    }
    

    









}
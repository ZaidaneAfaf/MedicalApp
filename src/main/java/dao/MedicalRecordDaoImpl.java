package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import metier.entities.Medecin;
import metier.entities.MedicalRecord;

public class MedicalRecordDaoImpl {
    private Connection connection;

    public MedicalRecordDaoImpl() {
        this.connection = SingletonConnection.getConnection();
    }
   

    public MedicalRecord getMedicalRecordByConsultationId(int consultationId) {
        MedicalRecord medicalRecord = null;
        String sql = "SELECT * FROM dossier_medical WHERE id_patient = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, consultationId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                medicalRecord = new MedicalRecord();
                medicalRecord.setId(rs.getInt("id"));
                medicalRecord.setPatientId(rs.getInt("id_patient"));
                medicalRecord.setDoctorId(rs.getInt("id_medecin"));
                medicalRecord.setServiceId(rs.getInt("id_service"));
                medicalRecord.setTraitements(rs.getString("traitements"));
                medicalRecord.setRemarques(rs.getString("remarques"));
                medicalRecord.setMedicalHistory(rs.getString("antecedents_medicaux"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return medicalRecord;
    }

   

    public boolean createMedicalRecord(int patientId, int doctorId, int serviceId, String traitements, String remarques, String medicalHistory) {
        String sql = "INSERT INTO dossier_medical (id_patient, id_medecin, id_service, traitements, remarques, antecedents_medicaux) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            ps.setInt(2, doctorId);
            ps.setInt(3, serviceId);
            ps.setString(4, traitements);
            ps.setString(5, remarques);
            ps.setString(6, medicalHistory);

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }




}

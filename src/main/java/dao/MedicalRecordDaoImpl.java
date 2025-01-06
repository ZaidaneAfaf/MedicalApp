package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;

import metier.entities.MedicalRecord;

public class MedicalRecordDaoImpl implements MedicalRecordDao {
    private Connection connection;

    public MedicalRecordDaoImpl() {
        this.connection = SingletonConnection.getConnection();
    }
    public List<MedicalRecord> getMedicalRecordsByServiceId(int serviceId) {
        List<MedicalRecord> records = new ArrayList<>();
        String sql = "SELECT m.id, m.id_patient, p.nom AS patientName, m.traitements, m.remarques, m.antecedents_medicaux AS antecedentsMedicaux " +
                     "FROM dossier_medical m " +
                     "JOIN patient p ON m.id_patient = p.id " +
                     "WHERE m.id_service = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, serviceId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                MedicalRecord record = new MedicalRecord();
                record.setId(rs.getInt("id"));
                record.setPatientId(rs.getInt("id_patient"));
                record.setPatientName(rs.getString("patientName")); // Set patient name
                record.setTraitements(rs.getString("traitements"));
                record.setRemarques(rs.getString("remarques"));
                record.setAntecedentsMedicaux(rs.getString("antecedentsMedicaux")); // Set medical history
                records.add(record);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return records;
    }
    public boolean hasMedicalRecord(int patientId) {
        String sql = "SELECT COUNT(*) FROM dossier_medical WHERE id_patient = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0; // Returns true if any record exists
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }


    public List<MedicalRecord> getMedicalRecordsByPatientId(int patientId) {
        List<MedicalRecord> records = new ArrayList<>();
        String sql = "SELECT m.traitements, m.remarques, m.antecedents_medicaux, s.nom_service AS serviceName, p.image, p.sexe " +
                     "FROM dossier_medical m " +
                     "JOIN service_medical s ON m.id_service = s.id " +
                     "JOIN patient p ON m.id_patient = p.id " +
                     "WHERE m.id_patient = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                MedicalRecord record = new MedicalRecord();
                record.setTraitements(rs.getString("traitements"));
                record.setRemarques(rs.getString("remarques"));
                record.setAntecedentsMedicaux(rs.getString("antecedents_medicaux"));
                record.setServiceName(rs.getString("serviceName"));
                byte[] imageBytes = rs.getBytes("image"); // Récupérer les bytes de l'image
                record.setImage(imageBytes); // Stocker les bytes directement
                record.setSexe(rs.getString("sexe"));
                records.add(record);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return records;
    }


    public MedicalRecord getMedicalRecordById(int recordId) {
        MedicalRecord record = null;
        String sql = "SELECT m.id, m.id_patient, p.nom AS patientName, m.traitements, m.remarques, m.antecedents_medicaux, p.sexe " +
                     "FROM dossier_medical m " +
                     "JOIN patient p ON m.id_patient = p.id " +
                     "WHERE m.id = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, recordId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                record = new MedicalRecord();
                record.setId(rs.getInt("id"));
                record.setPatientId(rs.getInt("id_patient"));
                record.setPatientName(rs.getString("patientName"));
                record.setTraitements(rs.getString("traitements"));
                record.setRemarques(rs.getString("remarques"));
                record.setAntecedentsMedicaux(rs.getString("antecedents_medicaux"));
                record.setSexe(rs.getString("sexe")); // Assurez-vous que cette ligne est présente
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return record;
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
    public boolean updateMedicalRecord(int recordId, String traitements, String remarques, String antecedentsMedicaux) {
        String sql = "UPDATE dossier_medical SET traitements = ?, remarques = ?, antecedents_medicaux = ? WHERE id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, traitements);
            ps.setString(2, remarques);
            ps.setString(3, antecedentsMedicaux);
            ps.setInt(4, recordId);
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    


    public boolean createMedicalRecord(int patientId, int doctorId, int serviceId, String traitements, String remarques, String medicalHistory) {
        String sql = "INSERT INTO dossier_medical (id_patient, id_medecin, id_service, traitements, remarques, antecedents_medicaux) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            // Setting parameters and adding debug outputs for tracing
            ps.setInt(1, patientId);
            System.out.println("Setting patientId: " + patientId);
            
            ps.setInt(2, doctorId);
            System.out.println("Setting doctorId: " + doctorId);
            
            ps.setInt(3, serviceId);
            System.out.println("Setting serviceId: " + serviceId);
            
            ps.setString(4, traitements);
            System.out.println("Setting traitements: " + traitements);
            
            ps.setString(5, remarques);
            System.out.println("Setting remarques: " + remarques);
            
            ps.setString(6, medicalHistory);
            System.out.println("Setting medicalHistory: " + medicalHistory);

            int rowsAffected = ps.executeUpdate();
            System.out.println("Rows affected after insert: " + rowsAffected);

            return rowsAffected > 0;
        } catch (SQLException e) {
            System.out.println("SQL Exception during insertion: " + e.getMessage());
            e.printStackTrace();
            return false;
       
       }
    }
	
    // Méthode pour récupérer le nombre de nouveaux dossiers pour un médecin
    public int getNewMedicalRecordsCountForDoctor(int doctorId) {
        String sql = "SELECT COUNT(*) AS count FROM dossier_medical WHERE id_medecin = ? AND is_new = TRUE";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, doctorId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // Méthode pour marquer les dossiers comme non nouveaux pour un médecin
    public void markMedicalRecordsAsNotNewForDoctor(int doctorId) {
        String sql = "UPDATE dossier_medical SET is_new = FALSE WHERE id_medecin = ? AND is_new = TRUE";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, doctorId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }}
    
    public String getImageByPatientId(int patientId) {
        String sql = "SELECT image FROM patient WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                byte[] imageBytes = rs.getBytes("image");
                if (imageBytes != null) {
                    return Base64.getEncoder().encodeToString(imageBytes); // Convertir en Base64
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null; // Retourner null si l'image n'est pas trouvée
    }
}
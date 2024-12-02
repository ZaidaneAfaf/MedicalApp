package dao;

import java.util.List;
import metier.entities.MedicalRecord;

public interface MedicalRecordDao {
    boolean createMedicalRecord(int patientId, int doctorId, int serviceId, String traitements, String remarques, String antecedentsMedicaux);
    MedicalRecord getMedicalRecordById(int id);
    List<MedicalRecord> getMedicalRecordsByServiceId(int serviceId);
    boolean updateMedicalRecord(int recordId, String traitements, String remarques, String antecedentsMedicaux);
       
      
}
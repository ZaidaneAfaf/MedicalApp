package dao;

import java.util.List;
import metier.entities.ConsultationRequest;

public interface ConsultationRequestDao {
    boolean addConsultationRequest(ConsultationRequest request);
    ConsultationRequest getConsultationRequestById(int id);
    List<ConsultationRequest> getAllConsultationRequests();
    boolean updateConsultationStatusById(int id, String status);
    List<ConsultationRequest> getConsultationRequestsByStatus(String status);
    List<ConsultationRequest> getValidConsultationRequests();
    List<ConsultationRequest> getConsultationsByPatientIdWithPrices(int patientId);
    void updateConsultationStatus(int consultationId, String status);
    ConsultationRequest getConsultationById(int consultationId);
}
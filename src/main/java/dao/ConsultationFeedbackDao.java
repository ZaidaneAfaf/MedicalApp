package dao;

import java.util.List;
import metier.entities.ConsultationFeedback;

public interface ConsultationFeedbackDao {
    // Ajouter un feedback
    boolean addFeedback(ConsultationFeedback feedback);

    // Récupérer tous les feedbacks
    List<ConsultationFeedback> getAllFeedback();

    // Récupérer les feedbacks pour une consultation spécifique
    List<ConsultationFeedback> getFeedbackByConsultationId(int consultationId);

    // Récupérer les feedbacks pour un patient spécifique
    List<ConsultationFeedback> getFeedbackByPatientId(int patientId);

    // Supprimer un feedback (optionnel)
    boolean deleteFeedback(int feedbackId);

    // Mettre à jour un feedback (optionnel)
    boolean updateFeedback(int feedbackId, int rating, String comment);
}
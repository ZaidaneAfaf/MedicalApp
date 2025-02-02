package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import metier.entities.ConsultationFeedback;

public class ConsultationFeedbackDaoImpl implements ConsultationFeedbackDao {
    private Connection connection;

    public ConsultationFeedbackDaoImpl() {
        this.connection = SingletonConnection.getConnection();
    }

    @Override
    public boolean addFeedback(ConsultationFeedback feedback) {
        String sql = "INSERT INTO consultation_feedback (consultation_id, patient_id, rating, comment) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, feedback.getConsultationId());
            ps.setInt(2, feedback.getPatientId());
            ps.setInt(3, feedback.getRating());
            ps.setString(4, feedback.getComment());
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<ConsultationFeedback> getAllFeedback() {
        List<ConsultationFeedback> feedbackList = new ArrayList<>();
        String sql = "SELECT * FROM consultation_feedback ORDER BY created_at DESC";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ConsultationFeedback feedback = new ConsultationFeedback();
                feedback.setId(rs.getInt("id"));
                feedback.setConsultationId(rs.getInt("consultation_id"));
                feedback.setPatientId(rs.getInt("patient_id"));
                feedback.setRating(rs.getInt("rating"));
                feedback.setComment(rs.getString("comment"));
                feedback.setCreatedAt(rs.getTimestamp("created_at"));
                feedbackList.add(feedback);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbackList;
    }

    @Override
    public List<ConsultationFeedback> getFeedbackByConsultationId(int consultationId) {
        List<ConsultationFeedback> feedbackList = new ArrayList<>();
        String sql = "SELECT * FROM consultation_feedback WHERE consultation_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, consultationId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ConsultationFeedback feedback = new ConsultationFeedback();
                feedback.setId(rs.getInt("id"));
                feedback.setConsultationId(rs.getInt("consultation_id"));
                feedback.setPatientId(rs.getInt("patient_id"));
                feedback.setRating(rs.getInt("rating"));
                feedback.setComment(rs.getString("comment"));
                feedback.setCreatedAt(rs.getTimestamp("created_at"));
                feedbackList.add(feedback);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbackList;
    }

    @Override
    public List<ConsultationFeedback> getFeedbackByPatientId(int patientId) {
        List<ConsultationFeedback> feedbackList = new ArrayList<>();
        String sql = "SELECT * FROM consultation_feedback WHERE patient_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ConsultationFeedback feedback = new ConsultationFeedback();
                feedback.setId(rs.getInt("id"));
                feedback.setConsultationId(rs.getInt("consultation_id"));
                feedback.setPatientId(rs.getInt("patient_id"));
                feedback.setRating(rs.getInt("rating"));
                feedback.setComment(rs.getString("comment"));
                feedback.setCreatedAt(rs.getTimestamp("created_at"));
                feedbackList.add(feedback);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feedbackList;
    }

    @Override
    public boolean deleteFeedback(int feedbackId) {
        String sql = "DELETE FROM consultation_feedback WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, feedbackId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateFeedback(int feedbackId, int rating, String comment) {
        String sql = "UPDATE consultation_feedback SET rating = ?, comment = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, rating);
            ps.setString(2, comment);
            ps.setInt(3, feedbackId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

}
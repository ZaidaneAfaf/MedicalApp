package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import metier.entities.ConsultationRequest;

public class ConsultationRequestDaoImpl {
    private Connection connection;

    public ConsultationRequestDaoImpl() {
        this.connection = SingletonConnection.getConnection();
    }

    public List<ConsultationRequest> getAllConsultationRequests() {
        List<ConsultationRequest> requests = new ArrayList<>();
        String sql = "SELECT dc.id, p.nom AS patientName, s.nom_service AS serviceName, dc.date_demande, dc.statut, dc.mutuelle " +
                     "FROM demande_consultation dc " +
                     "JOIN patient p ON dc.id_patient = p.id " +
                     "JOIN service_medical s ON dc.id_service = s.id";

        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ConsultationRequest request = new ConsultationRequest();
                request.setId(rs.getInt("id"));
                request.setPatientName(rs.getString("patientName"));
                request.setServiceName(rs.getString("serviceName"));
                request.setDateRequest(rs.getTimestamp("date_demande"));
                request.setStatus(rs.getString("statut"));
                request.setMutuelle(rs.getBoolean("mutuelle"));
                requests.add(request);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return requests;
    }

    
    public List<ConsultationRequest> getValidConsultationRequests() {
        List<ConsultationRequest> validRequests = new ArrayList<>();
        String sql = "SELECT dc.id, p.nom AS patientName, s.nom_service AS serviceName, dc.date_demande, dc.statut " +
                     "FROM demande_consultation dc " +
                     "JOIN patient p ON dc.id_patient = p.id " +
                     "JOIN service_medical s ON dc.id_service = s.id " +
                     "WHERE dc.statut = 'Validé'";  // Ensure you filter for valid requests only

        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ConsultationRequest request = new ConsultationRequest();
                request.setId(rs.getInt("id"));
                request.setPatientName(rs.getString("patientName"));
                request.setServiceName(rs.getString("serviceName"));
                request.setDateRequest(rs.getTimestamp("date_demande"));
                request.setStatus(rs.getString("statut"));
                validRequests.add(request);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return validRequests;
    }



    public ConsultationRequest getConsultationRequestById(int consultationId) {
        ConsultationRequest request = null;
        String sql = "SELECT dc.*, p.nom AS patient_name, s.nom_service AS serviceName " +
                "FROM demande_consultation dc " +
                "JOIN patient p ON dc.id_patient = p.id " +
                "JOIN service_medical s ON dc.id_service = s.id " +
                "WHERE dc.id = ?";

        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, consultationId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                request = new ConsultationRequest();
                request.setId(rs.getInt("id"));
                request.setServiceId(rs.getInt("id_service"));
                request.setPatientName(rs.getString("patient_name"));  // Correctly retrieving patient name
                request.setServiceName(rs.getString("serviceName"));  // Retrieve service name
                request.setDateRequest(rs.getTimestamp("date_demande"));
                request.setStatus(rs.getString("statut"));
                request.setMutuelle(rs.getBoolean("mutuelle"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return request;
    }



    public List<ConsultationRequest> getConsultationRequestsByPatientId(int patientId) {
        List<ConsultationRequest> requests = new ArrayList<>();
        String sql = "SELECT dc.id, s.nom_service AS serviceName, dc.date_demande, dc.statut, dc.mutuelle " +
                     "FROM demande_consultation dc " +
                     "JOIN service_medical s ON dc.id_service = s.id " +
                     "WHERE dc.id_patient = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ConsultationRequest request = new ConsultationRequest();
                    request.setId(rs.getInt("id"));
                    request.setServiceName(rs.getString("serviceName"));
                    request.setDateRequest(rs.getTimestamp("date_demande"));
                    request.setStatus(rs.getString("statut"));
                    request.setMutuelle(rs.getBoolean("mutuelle"));
                    requests.add(request);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return requests;
    }


    
    public boolean updateConsultationStatusById(int consultationId, String newStatus) {
        String sql = "UPDATE demande_consultation SET statut = ? WHERE id = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setInt(2, consultationId);

            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


    }






    


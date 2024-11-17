package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import metier.entities.ConsultationRequest;

public class ConsultationRequestDaoImpl implements ConsultationRequestDao {
    private Connection connection;

    public ConsultationRequestDaoImpl() {
        this.connection = SingletonConnection.getConnection();
    }

    private ConsultationRequest mapRowToConsultationRequest(ResultSet rs) throws SQLException {
        ConsultationRequest request = new ConsultationRequest();
        request.setId(rs.getInt("id"));
        request.setPatientName(rs.getString("patientName"));
        request.setServiceName(rs.getString("serviceName"));
        
        // Consistently handle dateRequest
        Timestamp timestamp = rs.getTimestamp("date_demande");
        if (timestamp != null) {
            request.setDateRequest(timestamp.toLocalDateTime());
        }
        
        request.setStatus(rs.getString("status"));
        request.setMutuelle(rs.getBoolean("mutuelle"));
        return request;
    }

    @Override
    public List<ConsultationRequest> getAllConsultationRequests() {
        List<ConsultationRequest> requests = new ArrayList<>();
        String sql = "SELECT c.id, p.nom AS patientName, s.nom_service AS serviceName, c.date_demande , c.statut AS status, c.mutuelle AS mutuelle " +
                     "FROM demande_consultation c " +
                     "JOIN patient p ON c.id_patient = p.id " +
                     "JOIN service_medical s ON c.id_service = s.id " +
                     "ORDER BY c.statut = 'N/A' DESC, c.date_demande ASC";

        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                requests.add(mapRowToConsultationRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }

    public List<ConsultationRequest> getConsultationRequestsByStatus(String status) {
        List<ConsultationRequest> requests = new ArrayList<>();
        String sql = "SELECT c.id, p.nom AS patientName, s.nom_service AS serviceName, c.date_demande , c.statut AS status, c.mutuelle AS mutuelle " +
                     "FROM demande_consultation c " +
                     "JOIN patient p ON c.id_patient = p.id " +
                     "JOIN service_medical s ON c.id_service = s.id " +
                     "WHERE c.statut = ? " +
                     "ORDER BY c.date_demande ASC";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    requests.add(mapRowToConsultationRequest(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }

    public ConsultationRequest getConsultationRequestById(int consultationId) {
        ConsultationRequest consultationRequest = null;
        String sql = "SELECT * FROM demande_consultation WHERE id = ?";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, consultationId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                consultationRequest = new ConsultationRequest();
                consultationRequest.setId(rs.getInt("id"));
                consultationRequest.setPatientId(rs.getInt("id_patient")); // Ensure this is correct
                consultationRequest.setServiceId(rs.getInt("id_service"));
                // Additional fields...
                System.out.println("Retrieved Patient ID from DB: " + consultationRequest.getPatientId()); // Debugging line
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return consultationRequest;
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

    @Override
    public boolean addConsultationRequest(ConsultationRequest request) {
        String sql = "INSERT INTO demande_consultation (id_patient, id_service, date_demande, statut, mutuelle) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, request.getPatientId());
            ps.setInt(2, request.getServiceId());
            ps.setTimestamp(3, Timestamp.valueOf(request.getDateeRequest())); // This should now work correctly
            ps.setString(4, request.getStatus());
            ps.setBoolean(5, request.isMutuelle());
            int rowsInserted = ps.executeUpdate();
            return rowsInserted > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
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
                Timestamp timestamp = rs.getTimestamp("date_demande");
                if (timestamp != null) {
                    request.setDateRequest(timestamp); // Directly set the Timestamp
                }
                request.setStatus(rs.getString("statut"));
                validRequests.add(request);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return validRequests;
    }



    public List<ConsultationRequest> getConsultationRequestsByPatientId(int patientId) {
        List<ConsultationRequest> requests = new ArrayList<>();
        String sql = "SELECT dc.id, s.nom_service AS serviceName, dc.date_demande, dc.statut AS status, dc.mutuelle " +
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

                    // Correctly handle the date column
                    Timestamp timestamp = rs.getTimestamp("date_demande");
                    if (timestamp != null) {
                        request.setDateRequest(timestamp.toLocalDateTime());
                    }

                    request.setStatus(rs.getString("status"));
                    request.setMutuelle(rs.getBoolean("mutuelle"));
                    requests.add(request);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return requests;
    }





    


    

	



    }






    


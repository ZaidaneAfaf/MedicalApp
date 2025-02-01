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

    public List<ConsultationRequest> getAllConsultationsWithPrices() {
        List<ConsultationRequest> consultations = new ArrayList<>();
        String sql = "SELECT c.id, p.nom AS patientName, s.nom_service AS serviceName, c.statut AS status, " +
                     "c.price, c.status_payment " +
                     "FROM demande_consultation c " +
                     "JOIN patient p ON c.id_patient = p.id " +
                     "JOIN service_medical s ON c.id_service = s.id " +
                     "WHERE c.statut = 'Valide'";

        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ConsultationRequest consultation = new ConsultationRequest();
                consultation.setId(rs.getInt("id"));
                consultation.setPatientName(rs.getString("patientName"));
                consultation.setServiceName(rs.getString("serviceName"));
                consultation.setStatus(rs.getString("status"));
                consultation.setPrice(rs.getDouble("price"));
                consultation.setStatusPayment(rs.getString("status_payment")); // Map status_payment
                consultations.add(consultation);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return consultations;
    }


    public boolean updateConsultationPrice(int consultationId, double price) {
        String sql = "UPDATE demande_consultation SET price = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setDouble(1, price);
            ps.setInt(2, consultationId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<ConsultationRequest> getConsultationsByPatientIdWithPrices(int patientId) {
        List<ConsultationRequest> consultations = new ArrayList<>();
        String sql = "SELECT c.id, s.nom_service AS serviceName, c.date_demande, c.price, c.status_payment " +
                     "FROM demande_consultation c " +
                     "JOIN service_medical s ON c.id_service = s.id " +
                     "WHERE c.id_patient = ? AND c.price > 0";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ConsultationRequest consultation = new ConsultationRequest();
                    consultation.setId(rs.getInt("id"));
                    consultation.setServiceName(rs.getString("serviceName"));
                    consultation.setDateRequest(rs.getTimestamp("date_demande").toLocalDateTime());
                    consultation.setPrice(rs.getDouble("price"));
                    consultation.setStatusPayment(rs.getString("status_payment")); // Retrieve status_payment
                    consultations.add(consultation);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return consultations;
    }

    public ConsultationRequest getConsultationById(int consultationId) {
        String query = "SELECT dc.id, dc.date_demande, dc.price, dc.status_payment, " +
                       "sm.nom_service AS service_name, p.nom AS patient_name " +
                       "FROM demande_consultation dc " +
                       "JOIN service_medical sm ON dc.id_service = sm.id " +
                       "JOIN patient p ON dc.id_patient = p.id " +
                       "WHERE dc.id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(query)) {
            stmt.setInt(1, consultationId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    ConsultationRequest consultation = new ConsultationRequest();
                    consultation.setId(rs.getInt("id"));
                    consultation.setDateDemande(rs.getTimestamp("date_demande").toLocalDateTime());
                    consultation.setPrice(rs.getDouble("price"));
                    consultation.setStatusPayment(rs.getString("status_payment"));
                    consultation.setServiceName(rs.getString("service_name"));
                    consultation.setPatientName(rs.getString("patient_name"));
                    return consultation;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }


    public void updateConsultationStatus(int consultationId, String status) {
        String sql = "UPDATE demande_consultation SET statut = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, consultationId);
            int rowsUpdated = ps.executeUpdate();
            System.out.println("Updated " + rowsUpdated + " rows for consultation ID: " + consultationId);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updatePaymentStatus(int consultationId, String status) {
        String sql = "UPDATE demande_consultation SET status_payment = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, consultationId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<ConsultationRequest> getAllConsultationRequests() {
        List<ConsultationRequest> requests = new ArrayList<>();
        String sql = "SELECT c.id, p.nom AS patientName, s.nom_service AS serviceName, c.date_demande, c.statut AS status, c.mutuelle AS mutuelle, " +
                     "COALESCE(c.date_rdv, 'Not Scheduled') AS rendezVous " +
                     "FROM demande_consultation c " +
                     "JOIN patient p ON c.id_patient = p.id " +
                     "JOIN service_medical s ON c.id_service = s.id " +
                     "ORDER BY c.statut = 'N/A' DESC, c.date_demande ASC";

        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ConsultationRequest request = new ConsultationRequest();
                request.setId(rs.getInt("id"));
                request.setPatientName(rs.getString("patientName"));
                request.setServiceName(rs.getString("serviceName"));
                request.setDateRequest(rs.getTimestamp("date_demande").toLocalDateTime());
                request.setStatus(rs.getString("status"));
                request.setMutuelle(rs.getBoolean("mutuelle"));
                request.setRendezVous(rs.getString("rendezVous")); // Ensure rendezVous is set
                requests.add(request);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }

    @Override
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

    @Override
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

                System.out.println("Retrieved Patient ID from DB: " + consultationRequest.getPatientId()); // Debugging line
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return consultationRequest;
    }

    public boolean updateConsultationStatusWithDate(int consultationId, String newStatus, String appointmentDateTime) {
        String sql = "UPDATE demande_consultation SET statut = ?, date_rdv = ?, isNew = CASE WHEN ? IN ('Valide', 'Non valide') THEN TRUE ELSE FALSE END WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setString(2, appointmentDateTime);
            ps.setString(3, newStatus); // Ajout de cette ligne pour la condition CASE
            ps.setInt(4, consultationId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }


    public boolean isAppointmentTaken(int consultationId, String appointmentDateTime) {
        String sql = "SELECT COUNT(*) AS count "
                   + "FROM demande_consultation dc "
                   + "WHERE CONCAT(dc.appointment_date, ' ', dc.appointment_time) = ? "
                   + "AND dc.id != ? AND dc.statut = 'Valide'";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, appointmentDateTime);
            ps.setInt(2, consultationId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("count") > 0; // Check if the count is greater than 0
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false; // No appointment conflicts found
    }




    @Override
    public boolean updateConsultationStatusById(int consultationId, String newStatus) {
        String sql = "UPDATE demande_consultation SET statut = ?, isNew = CASE WHEN ? IN ('Valide', 'Non valide') THEN TRUE ELSE FALSE END WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setString(2, newStatus);
            ps.setInt(3, consultationId);
            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }




    @Override
    public boolean addConsultationRequest(ConsultationRequest request) {
        String sql = "INSERT INTO demande_consultation (id_patient, id_service, date_demande, statut, mutuelle, isNew) VALUES (?, ?, ?, ?, ?, TRUE)";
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

    @Override
    public List<ConsultationRequest> getValidConsultationRequests() {
        List<ConsultationRequest> validRequests = new ArrayList<>();
        String sql = "SELECT dc.id, p.nom AS patientName, s.nom_service AS serviceName, dc.date_demande, dc.statut " +
                     "FROM demande_consultation dc " +
                     "JOIN patient p ON dc.id_patient = p.id " +
                     "JOIN service_medical s ON dc.id_service = s.id " +
                     "WHERE dc.statut = 'Valide'";  // Ensure you filter for valid requests only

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
        String sql = "SELECT dc.id, s.nom_service AS serviceName, dc.date_demande, dc.statut AS status, dc.mutuelle, " +
                     "COALESCE(dc.date_rdv, 'Not Scheduled') AS rendezVous " +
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
                    request.setRendezVous(rs.getString("rendezVous")); // Set rendez-vous
                    requests.add(request);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return requests;
    }

    public int getNewConsultationCountForPatient(int patientId) {
        String sql = "SELECT COUNT(*) AS count FROM demande_consultation WHERE id_patient = ? AND statut != 'N/A'";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("count");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    public void markConsultationAsNew(int consultationId) {
        String sql = "UPDATE demande_consultation SET isNew = TRUE WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, consultationId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    public void markConsultationsAsNotNew(int patientId) {
        String sql = "UPDATE demande_consultation SET isNew = FALSE WHERE id_patient = ? AND isNew = TRUE";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public int getNewConsultationRequestsCountByPatientId(int patientId) {
        String sql = "SELECT COUNT(*) AS count FROM demande_consultation WHERE id_patient = ? AND isNew = TRUE";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, patientId);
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
    


public int getServiceIdByConsultationId(int consultationId) {
    String sql = "SELECT id_service FROM demande_consultation WHERE id = ?";
    try (PreparedStatement ps = connection.prepareStatement(sql)) {
        ps.setInt(1, consultationId);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt("id_service");
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return -1; // Retourne -1 si l'ID du service n'est pas trouvé
}

public int getUnpaidConsultationCountForPatient(int patientId) {
    String sql = "SELECT COUNT(*) AS count FROM demande_consultation WHERE id_patient = ? AND statut = 'Valide' AND status_payment = 'unpaid'";
    try (PreparedStatement ps = connection.prepareStatement(sql)) {
        ps.setInt(1, patientId);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt("count");
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return 0;
}
public int getUnpaidInvoicesCount() {
    String sql = "SELECT COUNT(*) AS count FROM demande_consultation WHERE statut = 'Valide' AND status_payment = 'unpaid'";
    try (PreparedStatement ps = connection.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {
        if (rs.next()) {
            return rs.getInt("count");
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return 0;
}}



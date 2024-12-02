package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import metier.entities.ServiceMedical;

public class ServiceDaoImpl implements ServiceDao {
    private Connection connection;

    public ServiceDaoImpl() {
        this.connection = SingletonConnection.getConnection();
        if (connection != null) {
            System.out.println("Connexion à la base de données établie avec succès.");
        } else {
            System.out.println("Échec de la connexion à la base de données.");
        }
    }

    @Override
    public List<ServiceMedical> getAllServices() {
        List<ServiceMedical> services = new ArrayList<>();
        String sql = "SELECT id, nom_service, price FROM service_medical";
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ServiceMedical service = new ServiceMedical();
                service.setId(rs.getInt("id"));
                service.setNomService(rs.getString("nom_service"));
                service.setPrice(rs.getDouble("price"));
                services.add(service);

                // Log les données récupérées
                System.out.println("Service ID: " + service.getId() + ", Nom: " + service.getNomService() + ", Prix: " + service.getPrice());
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return services;
    }

    @Override
    public ServiceMedical getServiceById(int id) {
        String sql = "SELECT id, nom_service, price FROM service_medical WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ServiceMedical service = new ServiceMedical();
                    service.setId(rs.getInt("id"));
                    service.setNomService(rs.getString("nom_service"));
                    service.setPrice(rs.getDouble("price"));
                    return service;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public boolean deleteServiceById(int serviceId) {
        // Récupérer le nom du service avant de le supprimer
        ServiceMedical service = getServiceById(serviceId);
        if (service == null) {
            return false;
        }

        String serviceName = service.getNomService();

        // Mettre à jour les consultations pour dissocier le service et conserver l'historique
        updateConsultationsToNullService(serviceId, serviceName);
        // Mettre à jour les médecins pour dissocier le service et conserver l'historique
        updateMedecinsForService(serviceId, serviceName);
        // Mettre à jour les dossiers médicaux pour dissocier le service et conserver l'historique
        updateDossierMedicalForService(serviceId, serviceName);

        String sql = "DELETE FROM service_medical WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, serviceId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateConsultationsToNullService(int serviceId, String serviceName) {
        String sql = "UPDATE demande_consultation SET id_service = NULL, deleted_service_id = ?, deleted_service_name = ? WHERE id_service = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, serviceId);
            ps.setString(2, serviceName);
            ps.setInt(3, serviceId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateMedecinsForService(int serviceId, String serviceName) {
        String sql = "UPDATE medecin SET id_service = NULL, deleted_service_id = ?, deleted_service_name = ? WHERE id_service = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, serviceId);
            ps.setString(2, serviceName);
            ps.setInt(3, serviceId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateDossierMedicalForService(int serviceId, String serviceName) {
        String sql = "UPDATE dossier_medical SET id_service = NULL, deleted_service_id = ?, deleted_service_name = ? WHERE id_service = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, serviceId);
            ps.setString(2, serviceName);
            ps.setInt(3, serviceId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean addService(String nomService, double price) {
        String sql = "INSERT INTO service_medical (nom_service, price) VALUES (?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, nomService);
            ps.setDouble(2, price);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateService(int serviceId, String nomService, double price) {
        String sql = "UPDATE service_medical SET nom_service = ?, price = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, nomService);
            ps.setDouble(2, price);
            ps.setInt(3, serviceId);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public double getServicePriceById(int serviceId) {
        String sql = "SELECT price FROM service_medical WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, serviceId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("price");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }
}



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
    }

    public List<ServiceMedical> getAllServices() {
        List<ServiceMedical> services = new ArrayList<>();
        String sql = "SELECT id, nom_service FROM service_medical";
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ServiceMedical service = new ServiceMedical();
                service.setId(rs.getInt("id"));
                service.setNomService(rs.getString("nom_service"));
                services.add(service);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return services;
    }
}

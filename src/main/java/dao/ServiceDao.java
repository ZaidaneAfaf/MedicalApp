package dao;

import java.util.List;
import metier.entities.ServiceMedical;

public interface ServiceDao {
    List<ServiceMedical> getAllServices();
    ServiceMedical getServiceById(int id);
    boolean updateConsultationsToNullService(int serviceId, String serviceName);
    boolean updateMedecinsForService(int serviceId, String serviceName);
    boolean updateDossierMedicalForService(int serviceId, String serviceName);
    boolean deleteServiceById(int id);
	boolean updateService(int serviceId, String nomService, double price);
	boolean addService(String nomService, double price);
}
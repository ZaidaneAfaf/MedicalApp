package dao;

import java.util.List;
import metier.entities.Medecin;

public interface MedecinDao {
	List<Medecin> getAllDoctors();
    List<Medecin> getDoctorsByService(int serviceId);
}

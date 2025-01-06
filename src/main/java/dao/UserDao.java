package dao;

import java.sql.SQLException;
import java.util.List;
import metier.entities.User;

public interface UserDao {
    boolean addPatient(User patient);
    boolean addDoctor(String cin, String firstName, String lastName, String email, String phoneNumber, int idService, String password);
    boolean updateDoctor(int id, String cin, String firstName, String lastName, String email, String phoneNumber, String password, int idService);
    boolean updatePatient(int id, String cin, String firstName, String lastName, String email, String phoneNumber, String password, String dateOfBirth, String sexe, byte[] image);
    
    User verifyUser(String cin, String password) throws SQLException;
    User getPatientById(int id);
    User getDoctorById(int id);
    User getAdminbyId( int id);
    List<User> getAllPatients();
    List<User> getAllDoctors();
    boolean deleteAccount(int userId, String type);
}
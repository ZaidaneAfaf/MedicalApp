package web;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.google.gson.Gson;

import dao.ConsultationRequestDaoImpl;
import dao.MedicalRecordDaoImpl;
import dao.UserDaoImpl;
import metier.entities.ConsultationRequest;
import metier.entities.Medecin;
import metier.entities.MedecinDaoImpl;
import metier.entities.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ControleurServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        if (path.equals("/login.do")) {
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }  else if (path.equals("/register.do")) {
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } else if (path.equals("/requestConsultation.do")) {
            request.getRequestDispatcher("requestConsultation.jsp").forward(request, response);
        } else if (path.equals("/manageConsultations.do")) {
            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            List<ConsultationRequest> requests = consultationDao.getAllConsultationRequests();
            request.setAttribute("consultationRequests", requests);
            request.getRequestDispatcher("manageConsultations.jsp").forward(request, response);
        } else if (path.equals("/viewPatientConsultations.do")) {
            handleViewPatientConsultations(request, response);
        } else if (path.equals("/manageMedicalRecords.do")) {
            handleManageMedicalRecords(request, response);
        } else if (path.equals("/createMedicalRecord.do")) {
            handleCreateMedicalRecord(request, response);
        }else if (path.equals("/viewConsultationDetails.do")) {
            // Handle viewing consultation details
            int consultationId = Integer.parseInt(request.getParameter("id"));
            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            ConsultationRequest consultationDetails = consultationDao.getConsultationRequestById(consultationId);
            request.setAttribute("consultationDetails", consultationDetails);
            request.getRequestDispatcher("consultationDetails.jsp").forward(request, response);}
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        if (path.equals("/login")) {
            handleLogin(request, response);
        }
         else if (path.equals("/submitConsultationRequest")) {
            handleConsultationRequest(request, response);
        } else if (path.equals("/updateConsultationStatus.do")) {
            handleConsultationStatusUpdate(request, response);
        } else if (path.equals("/submitMedicalRecord.do")) {
            handleSubmitMedicalRecord(request, response);
        }else if (path.equals("/register")) {
            String cin = request.getParameter("cin");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");
            String firstName = request.getParameter("first_name");
            String lastName = request.getParameter("last_name");
            String phoneNumber = request.getParameter("phone_number");
            String dateOfBirth = request.getParameter("date_of_birth");

            // Input validation
            if (cin == null || password == null || confirmPassword == null || email == null ||
                firstName == null || lastName == null || phoneNumber == null || dateOfBirth == null) {
                request.setAttribute("errorMessage", "All fields are required.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            } else if (!password.equals(confirmPassword)) {
                request.setAttribute("errorMessage", "Passwords do not match.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            } else {
                // Create a new user object and set its properties
                User user = new User();
                user.setCin(cin);
                user.setPassword(password); // Remember to hash passwords for security in production
                user.setEmail(email);
                user.setFirstName(firstName);
                user.setLastName(lastName);
                user.setPhoneNumber(phoneNumber);
                user.setDateOfBirth(dateOfBirth);

                // Save the user as a patient
                UserDaoImpl userDao = new UserDaoImpl();
                boolean isUserAdded = userDao.addPatient(user);

                if (isUserAdded) {
                    request.setAttribute("successMessage", "Registration successful. Please log in.");
                    request.getRequestDispatcher("registerSuccess.jsp").forward(request, response);
                } else {
                    request.setAttribute("errorMessage", "Email or CIN already exists or an error occurred.");
                    request.getRequestDispatcher("register.jsp").forward(request, response);
                }
            }}
 

    }

    private void handleViewPatientConsultations(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User loggedInUser = (User) request.getSession().getAttribute("loggedUser");

        if (loggedInUser == null || !new UserDaoImpl().isPatient(loggedInUser)) {
            response.sendRedirect("login.jsp");
            return;
        }

        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
        List<ConsultationRequest> patientRequests = consultationDao.getConsultationRequestsByPatientId(loggedInUser.getId());

        request.setAttribute("consultationRequests", patientRequests);
        request.getRequestDispatcher("patientConsultations.jsp").forward(request, response);
    }

    private void handleManageMedicalRecords(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
        List<ConsultationRequest> validRequests = consultationDao.getValidConsultationRequests();

        request.setAttribute("consultationRequests", validRequests);
        request.getRequestDispatcher("manageMedicalRecords.jsp").forward(request, response);
    }

    private void handleCreateMedicalRecord(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int consultationId = Integer.parseInt(request.getParameter("id"));
            
            // Fetch consultation request details to get patient ID and service ID
            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            ConsultationRequest consultationRequest = consultationDao.getConsultationRequestById(consultationId);

            if (consultationRequest == null) {
                request.setAttribute("errorMessage", "Consultation request not found.");
                request.getRequestDispatcher("errorPage.jsp").forward(request, response);
                return;
            }

            // Fetch the list of available doctors based on the same service as the consultation
            MedecinDaoImpl medecinDao = new MedecinDaoImpl();
            List<Medecin> doctors = medecinDao.getDoctorsByService(consultationRequest.getServiceId());
            request.setAttribute("doctors", doctors); // Ensure doctors list is set
            request.setAttribute("consultationId", consultationId); // Ensure consultationId is set
            request.setAttribute("patientId", consultationRequest.getPatientId()); // Set patientId
            request.setAttribute("serviceId", consultationRequest.getServiceId()); // Set serviceId
            
            // Forward to JSP page for creating a medical record
            request.getRequestDispatcher("createMedicalRecord.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid consultation ID.");
            request.getRequestDispatcher("errorPage.jsp").forward(request, response);
        }
    }





    



    private void handleSubmitMedicalRecord(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int doctorId = Integer.parseInt(request.getParameter("doctorId"));
            int patientId = Integer.parseInt(request.getParameter("patientId")); // Retrieve patientId
            int serviceId = Integer.parseInt(request.getParameter("serviceId"));
            String traitements = request.getParameter("traitements");
            String remarques = request.getParameter("remarques");
            String medicalHistory = request.getParameter("antecedents_medicaux");

            // Debugging: Check if IDs are retrieved correctly
            System.out.println("doctorId: " + doctorId);
            System.out.println("patientId: " + patientId);
            System.out.println("serviceId: " + serviceId);

            MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
            boolean isCreated = medicalRecordDao.createMedicalRecord(patientId, doctorId, serviceId, traitements, remarques, medicalHistory);

            if (isCreated) {
                response.sendRedirect("manageMedicalRecords.do");
            } else {
                request.setAttribute("errorMessage", "Error while creating medical record.");
                request.getRequestDispatcher("createMedicalRecord.jsp").forward(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid consultation or doctor ID.");
            request.getRequestDispatcher("createMedicalRecord.jsp").forward(request, response);
        }
    }







    

    private void handleLogin(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String cin = request.getParameter("cin");
        String password = request.getParameter("password");

        UserDaoImpl userDao = new UserDaoImpl();
        User user;
        try {
            user = userDao.verifyUser(cin, password);
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while trying to log you in. Please try again later.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        if (user != null) {
            request.getSession().setAttribute("loggedUser", user);
            if (userDao.isAdmin(user)) {
                request.getRequestDispatcher("adminHome.jsp").forward(request, response);
            } else if (userDao.isPatient(user)) {
                request.getRequestDispatcher("patientHome.jsp").forward(request, response);
            } else if (userDao.isDoctor(user)) {
                request.getRequestDispatcher("doctorHome.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("errorMessage", "Invalid CIN or password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
    private void handleConsultationRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("loggedUser");

        if (user == null) {
            request.setAttribute("errorMessage", "You need to be logged in to submit a consultation request.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        int idService = Integer.parseInt(request.getParameter("id_service"));
        int mutuelle = Integer.parseInt(request.getParameter("mutuelle"));
        String status = "N/A";

        UserDaoImpl userDao = new UserDaoImpl();
        boolean isRequestSaved = userDao.addConsultationRequest(user.getId(), idService, status, mutuelle == 1);

        if (isRequestSaved) {
            request.setAttribute("successMessage", "Your consultation request has been submitted.");
            request.getRequestDispatcher("patientHome.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "There was an error processing your request.");
            request.getRequestDispatcher("requestConsultation.jsp").forward(request, response);
        }
    }

    private void handleConsultationStatusUpdate(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int consultationId = Integer.parseInt(request.getParameter("id"));
        String newStatus = request.getParameter("status");

        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
        boolean isUpdated = consultationDao.updateConsultationStatusById(consultationId, newStatus);

        if (isUpdated) {
            request.setAttribute("successMessage", "Consultation status updated successfully.");
        } else {
            request.setAttribute("errorMessage", "Failed to update consultation status.");
        }

        List<ConsultationRequest> requests = consultationDao.getAllConsultationRequests();
        request.setAttribute("consultationRequests", requests);
        request.getRequestDispatcher("manageConsultations.jsp").forward(request, response);
    }

    


}

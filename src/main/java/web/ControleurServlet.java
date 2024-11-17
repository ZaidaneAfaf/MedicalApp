package web;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.google.gson.Gson;

import dao.ConsultationRequestDaoImpl;
import dao.MedecinDaoImpl;
import dao.MedicalRecordDaoImpl;
import dao.UserDaoImpl;
import metier.entities.ConsultationRequest;
import metier.entities.Medecin;
import metier.entities.MedicalRecord;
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
        } else if (path.equals("/addAccountForm.do")) {
            request.getRequestDispatcher("addAccountForm.jsp").forward(request, response);
        } else if (path.equals("/requestConsultation.do")) {
            request.getRequestDispatcher("requestConsultation.jsp").forward(request, response);
        } else if (path.equals("/viewPatientRecords.do")) {
            handleViewPatientRecords(request, response);
        }else if (path.equals("/editAccount.do")) {
        	handleEditAccountForm(request, response);
        }else if (path.equals("/viewMedicalRecords.do")) {
        	handleViewMedicalRecords(request, response);
        }else if (path.equals("/manageConsultations.do")) {
            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            String status = request.getParameter("status");
            List<ConsultationRequest> requests;

            if (status != null && !status.isEmpty()) {
                requests = consultationDao.getConsultationRequestsByStatus(status);
            } else {
                requests = consultationDao.getAllConsultationRequests();
            }

            request.setAttribute("consultationRequests", requests);
            request.setAttribute("statusFilter", status); // To preserve the selected filter in JSP
            request.getRequestDispatcher("manageConsultations.jsp").forward(request, response);
        } else if (path.equals("/updateConsultationStatus.do")) {
            int consultationId = Integer.parseInt(request.getParameter("id"));
            String newStatus = request.getParameter("status");

            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            boolean isUpdated = consultationDao.updateConsultationStatusById(consultationId, newStatus);

            if (isUpdated) {
                response.sendRedirect("manageConsultations.do"); // Refresh the consultation list
            } else {
                request.setAttribute("errorMessage", "Failed to update consultation status.");
                request.getRequestDispatcher("manageConsultations.jsp").forward(request, response);
            }
        }else if (path.equals("/updateMedicalRecord.do")) {
            handleUpdateMedicalRecord(request, response);
        } else if (path.equals("/viewPatientConsultations.do")) {
            handleViewPatientConsultations(request, response);
        }else if (path.equals("/viewAccount.do")) {
        	handleViewAccount(request, response);
        } else if (path.equals("/manageMedicalRecords.do")) {
            handleManageMedicalRecords(request, response);
        } else if (path.equals("/viewAssignedRecords.do")) {
            handleViewAssignedRecords(request, response);
        }else if (path.equals("/manageAccounts.do")) {
        	handleManageAccounts(request, response);
        }  else if (path.equals("/deleteAccount.do")) {
            handleDeleteAccount(request, response);
        }else if (path.equals("/createMedicalRecord.do")) {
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
            try {
				handleLogin(request, response);
			} catch (ServletException | IOException | SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
        }else if (path.equals("/addAccount.do")) {
        	handleSubmitNewAccount(request, response);
        } else if (path.equals("/submitConsultationRequest")) {
            handleConsultationRequest(request, response);
        } else if (path.equals("/submitUpdatedMedicalRecord.do")) {
            handleSubmitUpdatedMedicalRecord(request, response);
        } else if (path.equals("/updateConsultationStatus.do")) {
            handleConsultationStatusUpdate(request, response);
        }else if (path.equals("/submitEditAccount.do")) {
        	handleSubmitEditAccount(request, response);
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
    private void handleManageAccounts(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        UserDaoImpl userDao = new UserDaoImpl();
        String type = request.getParameter("type");

        // Set a default type if `type` is null or empty
        if (type == null || type.isEmpty()) {
            type = "doctor"; // Default to doctor if no type is provided
        }

        List<User> accounts;
        if ("doctor".equals(type)) {
            accounts = userDao.getAllDoctorss();
        } else {
            accounts = userDao.getAllPatients();
        }

        request.setAttribute("accounts", accounts);
        request.setAttribute("accountType", type); // To identify the selected type in JSP
        request.getRequestDispatcher("manageAccounts.jsp").forward(request, response);
    }

    private void handleDeleteAccount(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("id"));
        String userType = request.getParameter("type"); // Should be either "doctor" or "patient"
        
        UserDaoImpl userDao = new UserDaoImpl();
        boolean isDeleted = userDao.deleteAccount(userId, userType);
        
        if (isDeleted) {
            request.setAttribute("successMessage", "Account deleted successfully.");
        } else {
            request.setAttribute("errorMessage", "Error deleting account.");
        }
        
        // Redirect or forward back to the manage accounts page
        response.sendRedirect("manageAccounts.do"); // Adjust this path if needed
    }

    private void handleViewMedicalRecords(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get the logged-in user (patient)
        User loggedPatient = (User) request.getSession().getAttribute("loggedUser");

        if (loggedPatient == null) {
            response.sendRedirect("login.jsp"); // Redirect to login if patient is not logged in
            return;
        }

        // Fetch medical records assigned to the patient
        int patientId = loggedPatient.getId();
        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        List<MedicalRecord> medicalRecords = medicalRecordDao.getMedicalRecordsByPatientId(patientId);

        // Pass the records to the JSP page
        request.setAttribute("medicalRecords", medicalRecords);
        request.getRequestDispatcher("viewMedicalRecords.jsp").forward(request, response);
    }

 // Method to display all assigned records with an update option
    private void handleViewAssignedRecords(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User loggedDoctor = (User) request.getSession().getAttribute("loggedUser");
        
        if (loggedDoctor == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int serviceId = loggedDoctor.getServiceId();
        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        List<MedicalRecord> medicalRecords = medicalRecordDao.getMedicalRecordsByServiceId(serviceId);

        request.setAttribute("medicalRecords", medicalRecords);
        request.getRequestDispatcher("viewAssignedRecords.jsp").forward(request, response);
    }

    // Method to load a specific medical record for updating
    private void handleUpdateMedicalRecord(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int recordId = Integer.parseInt(request.getParameter("id"));
        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        MedicalRecord medicalRecord = medicalRecordDao.getMedicalRecordById(recordId);

        request.setAttribute("medicalRecord", medicalRecord);
        request.getRequestDispatcher("updateMedicalRecord.jsp").forward(request, response);
    }

    // Method to handle the update form submission
    private void handleSubmitUpdatedMedicalRecord(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int recordId = Integer.parseInt(request.getParameter("recordId"));
        String traitements = request.getParameter("traitements");
        String remarques = request.getParameter("remarques");
        String antecedentsMedicaux = request.getParameter("antecedents_medicaux");

        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        boolean isUpdated = medicalRecordDao.updateMedicalRecord(recordId, traitements, remarques, antecedentsMedicaux);

        if (isUpdated) {
            response.sendRedirect("viewAssignedRecords.do");
        } else {
            request.setAttribute("errorMessage", "Error updating the medical record.");
            handleUpdateMedicalRecord(request, response);
        }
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
        int consultationId = Integer.parseInt(request.getParameter("id"));
        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
        ConsultationRequest consultationRequest = consultationDao.getConsultationRequestById(consultationId);

        if (consultationRequest != null) {
            int patientId = consultationRequest.getPatientId();
            System.out.println("Setting patientId: " + patientId); // Debugging line
            request.setAttribute("patientId", patientId);
            request.setAttribute("consultationId", consultationId);
            request.setAttribute("serviceId", consultationRequest.getServiceId());

            MedecinDaoImpl medecinDao = new MedecinDaoImpl();
            List<Medecin> doctors = medecinDao.getDoctorsByService(consultationRequest.getServiceId());
            request.setAttribute("doctors", doctors);
            request.getRequestDispatcher("createMedicalRecord.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Consultation request not found.");
            request.getRequestDispatcher("errorPage.jsp").forward(request, response);
        }
    }


    private void handleSubmitMedicalRecord(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String doctorIdParam = request.getParameter("doctorId");
            String patientIdParam = request.getParameter("patientId");
            String serviceIdParam = request.getParameter("serviceId");
            String traitements = request.getParameter("traitements");
            String remarques = request.getParameter("remarques");
            String medicalHistory = request.getParameter("antecedents_medicaux");

            // Debugging: Log all parameters received
            System.out.println("Submitting Medical Record with details:");
            System.out.println("Doctor ID Param: " + doctorIdParam);
            System.out.println("Patient ID Param: " + patientIdParam);
            System.out.println("Service ID Param: " + serviceIdParam);

            if (doctorIdParam == null || doctorIdParam.isEmpty() || 
                patientIdParam == null || patientIdParam.isEmpty() || 
                serviceIdParam == null || serviceIdParam.isEmpty()) {
                request.setAttribute("errorMessage", "Invalid or missing doctor, patient, or service ID.");
                request.getRequestDispatcher("createMedicalRecord.jsp").forward(request, response);
                return;
            }

            int doctorId = Integer.parseInt(doctorIdParam);
            int patientId = Integer.parseInt(patientIdParam);
            int serviceId = Integer.parseInt(serviceIdParam);

            System.out.println("Parsed Doctor ID: " + doctorId);
            System.out.println("Parsed Patient ID: " + patientId); // Confirm this is not 0
            System.out.println("Parsed Service ID: " + serviceId);

            if (patientId == 0) {
                request.setAttribute("errorMessage", "Patient ID is invalid (cannot be zero).");
                request.getRequestDispatcher("createMedicalRecord.jsp").forward(request, response);
                return;
            }

            MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
            boolean isCreated = medicalRecordDao.createMedicalRecord(patientId, doctorId, serviceId, traitements, remarques, medicalHistory);

            if (isCreated) {
                response.sendRedirect("manageMedicalRecords.do");
            } else {
                request.setAttribute("errorMessage", "Error while creating medical record.");
                request.getRequestDispatcher("createMedicalRecord.jsp").forward(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid doctor, patient, or service ID format.");
            request.getRequestDispatcher("createMedicalRecord.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An unexpected error occurred.");
            request.getRequestDispatcher("createMedicalRecord.jsp").forward(request, response);
        }
    }



    private void handleViewPatientRecords(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User loggedDoctor = (User) request.getSession().getAttribute("loggedUser");
        if (loggedDoctor == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int serviceId = loggedDoctor.getServiceId();
        if (serviceId == 0) {
            request.setAttribute("errorMessage", "No service ID associated with the logged-in doctor.");
            request.getRequestDispatcher("errorPage.jsp").forward(request, response);
            return;
        }

        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        List<MedicalRecord> medicalRecords = medicalRecordDao.getMedicalRecordsByServiceId(serviceId);

        request.setAttribute("medicalRecords", medicalRecords);
        request.getRequestDispatcher("viewPatientRecords.jsp").forward(request, response);
    }

    private void handleEditAccountForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String type = request.getParameter("type");

        UserDaoImpl userDao = new UserDaoImpl();
        User account;

        if ("doctor".equals(type)) {
            account = userDao.getDoctorById(id);
        } else {
            account = userDao.getPatientById(id);
        }

        request.setAttribute("account", account);
        request.setAttribute("accountType", type);
        request.getRequestDispatcher("editAccount.jsp").forward(request, response);
    }
    private void handleViewAccount(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String type = request.getParameter("type");

        UserDaoImpl userDao = new UserDaoImpl();
        User account;

        if ("doctor".equals(type)) {
            account = userDao.getDoctorById(id);
        } else {
            account = userDao.getPatientById(id);
        }

        request.setAttribute("account", account);
        request.setAttribute("accountType", type);
        request.getRequestDispatcher("viewAccount.jsp").forward(request, response);
    }


    private void handleSubmitEditAccount(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String type = request.getParameter("type");

        String cin = request.getParameter("cin");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String phoneNumber = request.getParameter("phoneNumber");
        String password = request.getParameter("password"); // New password field

        UserDaoImpl userDao = new UserDaoImpl();

        if ("doctor".equals(type)) {
            int idService = Integer.parseInt(request.getParameter("idService"));
            userDao.updateDoctor(id, cin, firstName, lastName, email, phoneNumber, password, idService);
        } else {
            String dateOfBirth = request.getParameter("dateOfBirth");
            userDao.updatePatient(id, cin, firstName, lastName, email, phoneNumber, password, dateOfBirth);
        }

        response.sendRedirect("manageAccounts.do?type=" + type);
    }

    

    private void handleLogin(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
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
                int serviceId = userDao.getServiceIdByUserId(user.getId());
                user.setServiceId(serviceId);
                System.out.println("Service ID for logged doctor: " + serviceId);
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
    
    private void handleSubmitNewAccount(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String type = request.getParameter("type"); // 'patient' or 'doctor'

        // Retrieve common form fields
        String cin = request.getParameter("cin");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String phoneNumber = request.getParameter("phoneNumber");
        String password = request.getParameter("password");

        UserDaoImpl userDao = new UserDaoImpl();
        boolean isAdded = false;

        try {
            if ("patient".equals(type)) {
                // Patient-specific field
                String dateOfBirth = request.getParameter("dateOfBirth");
                isAdded = userDao.addPatients(cin, firstName, lastName, email, phoneNumber, dateOfBirth, password);
            } else if ("doctor".equals(type)) {
                // Doctor-specific field
                int idService = Integer.parseInt(request.getParameter("idService"));
                isAdded = userDao.addDoctor(cin, firstName, lastName, email, phoneNumber, idService, password);
            }

            if (isAdded) {
                response.sendRedirect("manageAccounts.do?type=" + type); // Redirect to Manage Accounts
            } else {
                request.setAttribute("errorMessage", "Failed to add account. Please check your inputs.");
                request.getRequestDispatcher("addAccountForm.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while adding the account. Details: " + e.getMessage());
            request.getRequestDispatcher("addAccountForm.jsp").forward(request, response);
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

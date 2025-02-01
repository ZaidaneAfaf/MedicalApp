package web;


import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.PDPageContentStream;
import org.apache.pdfbox.pdmodel.font.PDType1Font;

import com.google.gson.Gson;

import dao.ConsultationRequestDaoImpl;
import dao.MedecinDaoImpl;
import dao.MedicalRecordDaoImpl;
import dao.ServiceDaoImpl;
import dao.UserDaoImpl;
import metier.entities.ConsultationRequest;
import metier.entities.Medecin;
import metier.entities.MedicalRecord;
import metier.entities.ServiceMedical;
import metier.entities.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;


@WebServlet("/ControleurServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
    maxFileSize = 1024 * 1024 * 10,      // 10 MB
    maxRequestSize = 1024 * 1024 * 100   // 100 MB
)

public class ControleurServlet extends HttpServlet {
	

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        if (path.equals("/image.do")) {
            serveImage(request, response);
        } else if (path.equals("/login.do")) {
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else if (path.equals("/register.do")) {
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } else if (path.equals("/cardDetails.do")) {
            request.getRequestDispatcher("cardDetails.jsp").forward(request, response);
        } else if (path.equals("/manageInvoices.do")) {
            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            List<ConsultationRequest> consultations = consultationDao.getAllConsultationsWithPrices();
            request.setAttribute("consultations", consultations);
            request.getRequestDispatcher("manageInvoices.jsp").forward(request, response);
        } else if (path.equals("/addAccountForm.do")) {
            request.getRequestDispatcher("addAccountForm.jsp").forward(request, response);
        } else if (path.equals("/requestConsultation.do")) {
            request.getRequestDispatcher("requestConsultation.jsp").forward(request, response);
        } else if (path.equals("/viewPatientRecords.do")) {
            handleViewPatientRecords(request, response);
        } else if (path.equals("/editAccount.do")) {
            handleEditAccountForm(request, response);
        } else if (path.equals("/viewMedicalRecords.do")) {
            handleViewMedicalRecords(request, response);
        } else if (path.equals("/manageConsultations.do")) {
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
                updateNaStatusCount(request); // Update the count after status change
                int patientId = consultationDao.getConsultationRequestById(consultationId).getPatientId();
                updateNewConsultationCountForPatient(request, patientId); // Update the new consultation count for the patient
                response.sendRedirect("manageConsultations.do"); // Refresh the consultation list
            } else {
                request.setAttribute("errorMessage", "Failed to update consultation status.");
                request.getRequestDispatcher("manageConsultations.jsp").forward(request, response);
            }
        } else if (path.equals("/updateMedicalRecord.do")) {
            handleUpdateMedicalRecord(request, response);
        } else if (path.equals("/viewPatientConsultations.do")) {
            handleViewPatientConsultations(request, response);
        } else if (path.equals("/viewAccount.do")) {
            handleViewAccount(request, response);
        } else if (path.equals("/payInvoice.do")) {
            HttpSession session = request.getSession(false); // Do not create a new session
            if (session == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            Integer patientId = (Integer) session.getAttribute("patientId");
            if (patientId == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            System.out.println("Patient ID: " + patientId);

            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            List<ConsultationRequest> consultations = consultationDao.getConsultationsByPatientIdWithPrices(patientId);
            if (consultations.isEmpty()) {
                System.out.println("No consultations found for Patient ID: " + patientId);
            } else {
                consultations.forEach(consultation -> {
                    System.out.println("Consultation - ID: " + consultation.getId() +
                                       ", Service: " + consultation.getServiceName() +
                                       ", Price: " + consultation.getPrice());
                });
            }

            request.setAttribute("consultations", consultations);
            request.setAttribute("totalPrice", consultations.stream().mapToDouble(ConsultationRequest::getPrice).sum());
            request.getRequestDispatcher("payInvoice.jsp").forward(request, response);
        } else if (path.equals("/manageMedicalRecords.do")) {
            handleManageMedicalRecords(request, response);
        } else if (path.equals("/viewAssignedRecords.do")) {
            handleViewAssignedRecords(request, response);
        } else if (path.equals("/manageAccounts.do")) {
            handleManageAccounts(request, response);
        } else if (path.equals("/deleteAccount.do")) {
            handleDeleteAccount(request, response);
        } else if (path.equals("/createMedicalRecord.do")) {
            handleCreateMedicalRecord(request, response);
        } else if (path.equals("/viewConsultationDetails.do")) {
            // Handle viewing consultation details
            int consultationId = Integer.parseInt(request.getParameter("id"));
            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            ConsultationRequest consultationDetails = consultationDao.getConsultationRequestById(consultationId);
            request.setAttribute("consultationDetails", consultationDetails);
            request.getRequestDispatcher("consultationDetails.jsp").forward(request, response);
        }else if (path.equals("/manageServices.do")) {
            handleManageServices(request, response);
        } else if (path.equals("/deleteService.do")) {
            handleDeleteService(request, response);
        } else if (path.equals("/addServiceForm.do")) {
            request.getRequestDispatcher("addServiceForm.jsp").forward(request, response);
        } else if (path.equals("/editServiceForm.do")) {
            handleEditServiceForm(request, response);
        } else if (path.equals("/generateInvoice.do")) {
            handleGenerateInvoice(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        if (path.equals("/login")) {
            try {
                handleLogin(request, response);
            } catch (ServletException | IOException | SQLException e) {
                e.printStackTrace();
            }
        } else if (path.equals("/processCardPayment.do")) {
            int consultationId = Integer.parseInt(request.getParameter("consultationId"));
            String cardNumber = request.getParameter("cardNumber");
            String expiryDate = request.getParameter("expiryDate");
            String cvv = request.getParameter("cvv");

            if (cardNumber.length() == 16 && cvv.length() == 3) {
                ConsultationRequestDaoImpl dao = new ConsultationRequestDaoImpl();
                dao.updatePaymentStatus(consultationId, "Paid");
                ConsultationRequest consultation = dao.getConsultationById(consultationId);
                double price = consultation.getPrice();
                System.out.println("Payment processed for consultation ID: " + consultationId + ", Amount: " + price);

                int patientId = consultation.getPatientId();
                updateUnpaidConsultationCountForPatient(request, patientId);

                // Generate PDF Invoice
                String pdfPath = getServletContext().getRealPath("/") + "invoices/invoice_" + consultationId + ".pdf";
                File directory = new File(getServletContext().getRealPath("/") + "invoices");
                if (!directory.exists()) {
                    directory.mkdirs(); // Create the invoices directory if it doesn't exist
                }

                try (PDDocument document = new PDDocument()) {
                    PDPage page = new PDPage();
                    document.addPage(page);

                    try (PDPageContentStream contentStream = new PDPageContentStream(document, page)) {
                        // Title Section
                        contentStream.setFont(PDType1Font.HELVETICA_BOLD, 20);
                        contentStream.beginText();
                        contentStream.newLineAtOffset(50, 750); // Start position
                        contentStream.showText("Invoice for Service Payment");
                        contentStream.endText();

                        // Line Under Title
                        contentStream.setLineWidth(1);
                        contentStream.moveTo(50, 745);
                        contentStream.lineTo(550, 745);
                        contentStream.stroke();

                        // General Information
                        contentStream.setFont(PDType1Font.HELVETICA, 12);
                        contentStream.beginText();
                        contentStream.newLineAtOffset(50, 720);
                        contentStream.showText("Date: " + LocalDateTime.now());
                        contentStream.newLineAtOffset(0, -20); // Move cursor down
                        contentStream.showText("Consultation ID: " + consultationId);
                        contentStream.newLineAtOffset(0, -20); // Move cursor down
                        contentStream.showText("Patient: " + consultation.getPatientName());
                        contentStream.newLineAtOffset(0, -20); // Move cursor down
                        contentStream.showText("Service: " + consultation.getServiceName());
                        contentStream.endText();

                        // Table Headers
                        contentStream.setFont(PDType1Font.HELVETICA_BOLD, 12);
                        contentStream.beginText();
                        contentStream.newLineAtOffset(50, 620); // Position for table headers
                        contentStream.showText("Description");
                        contentStream.newLineAtOffset(300, 0); // Move horizontally for the second column
                        contentStream.showText("Amount (MAD)");
                        contentStream.endText();

                        // Line Under Table Headers
                        contentStream.setLineWidth(0.5f);
                        contentStream.moveTo(50, 615);
                        contentStream.lineTo(550, 615);
                        contentStream.stroke();

                        // Table Content
                        contentStream.setFont(PDType1Font.HELVETICA, 12);
                        contentStream.beginText();
                        contentStream.newLineAtOffset(50, 590); // Position for the first row
                        contentStream.showText(consultation.getServiceName());
                        contentStream.newLineAtOffset(300, 0); // Move horizontally for the second column
                        contentStream.showText(String.valueOf(price));
                        contentStream.endText();

                        // Footer
                        contentStream.setFont(PDType1Font.HELVETICA, 10);
                        contentStream.beginText();
                        contentStream.newLineAtOffset(50, 50);
                        contentStream.showText("Thank you for choosing our services.");
                        contentStream.newLineAtOffset(0, -15); // Move cursor down
                        contentStream.showText("For inquiries, contact +212 547 478 478 or email healthcenter@gmail.com.");
                        contentStream.endText();
                    }

                    document.save(pdfPath);
                    System.out.println("Invoice generated at: " + pdfPath);
                } catch (Exception e) {
                    e.printStackTrace();
                }

                // Redirect back to the payInvoice page
                response.sendRedirect(request.getContextPath() + "/payInvoice.do");
            } else {
                request.setAttribute("errorMessage", "Invalid card details. Please try again.");
                request.getRequestDispatcher("cardDetails.jsp").forward(request, response);
            }
        } else if (path.equals("/addAccount.do")) {
            handleSubmitNewAccount(request, response);
        } else if (path.equals("/updateConsultationPrices.do")) {
            String[] consultationIds = request.getParameterValues("consultationIds");
            String[] prices = request.getParameterValues("prices");

            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            for (int i = 0; i < consultationIds.length; i++) {
                int consultationId = Integer.parseInt(consultationIds[i]);
                double price = Double.parseDouble(prices[i]);
                consultationDao.updateConsultationPrice(consultationId, price);
            }

            response.sendRedirect("manageInvoices.do");
        } else if (path.equals("/submitConsultationRequest")) {
            handleConsultationRequest(request, response);
        } else if (path.equals("/submitUpdatedMedicalRecord.do")) {
            handleSubmitUpdatedMedicalRecord(request, response);
        } else if (path.equals("/updateConsultationStatus.do")) {
            handleUpdateConsultationStatus(request, response);
        } else if (path.equals("/submitEditAccount.do")) {
            handleSubmitEditAccount(request, response);
        } else if (path.equals("/submitMedicalRecord.do")) {
            handleSubmitMedicalRecord(request, response);
        } else if (path.equals("/register")) {
            String cin = request.getParameter("cin");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");
            String firstName = request.getParameter("first_name");
            String lastName = request.getParameter("last_name");
            String phoneNumber = request.getParameter("phone_number");
            String dateOfBirth = request.getParameter("date_of_birth");
            String sexe = request.getParameter("sexe");
            Part filePart = request.getPart("image");

            if (cin == null || password == null || confirmPassword == null || email == null ||
                firstName == null || lastName == null || phoneNumber == null || dateOfBirth == null || sexe == null || filePart == null) {
                request.setAttribute("errorMessage", "All fields are required.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            } else if (!password.equals(confirmPassword)) {
                request.setAttribute("errorMessage", "Passwords do not match.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            } else {
                InputStream inputStream = filePart.getInputStream();
                byte[] imageBytes = inputStream.readAllBytes();

                User user = new User();
                user.setCin(cin);
                user.setPassword(password);
                user.setEmail(email);
                user.setFirstName(firstName);
                user.setLastName(lastName);
                user.setPhoneNumber(phoneNumber);
                user.setDateOfBirth(dateOfBirth);
                user.setSexe(sexe);
                user.setImage(imageBytes);

                UserDaoImpl userDao = new UserDaoImpl();
                boolean isUserAdded = userDao.addPatient(user);

                if (isUserAdded) {
                    request.setAttribute("successMessage", "Registration successful. Please log in.");
                    request.getRequestDispatcher("registerSuccess.jsp").forward(request, response);
                } else {
                    request.setAttribute("errorMessage", "Email or CIN already exists or an error occurred.");
                    request.getRequestDispatcher("register.jsp").forward(request, response);
                }
            }
        } else if (path.equals("/addService.do")) {
            handleAddService(request, response);
        } else if (path.equals("/updateService.do")) {
            handleUpdateService(request, response);
        }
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

    private void updateUnpaidConsultationCountForPatient(HttpServletRequest request, int patientId) {
        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
        int unpaidConsultationCount = consultationDao.getUnpaidConsultationCountForPatient(patientId);
        HttpSession session = request.getSession();
        session.setAttribute("unpaidConsultationCount", unpaidConsultationCount);
    }

    protected void handleViewMedicalRecords(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User loggedPatient = (User) request.getSession().getAttribute("loggedUser");

        if (loggedPatient == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int patientId = loggedPatient.getId();
        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        List<MedicalRecord> medicalRecords = medicalRecordDao.getMedicalRecordsByPatientId(patientId);

        UserDaoImpl userDao = new UserDaoImpl();
        User patient = userDao.getPatientById(patientId);
        String patientImageBase64 = medicalRecordDao.getImageByPatientId(patientId); // Stocker l'image en Base64
        String patientSexe = patient.getSexe();

        request.setAttribute("medicalRecords", medicalRecords);
        request.setAttribute("patientImageBase64", patientImageBase64); // Passer l'image en Base64
        request.setAttribute("patientSexe", patientSexe);

        request.getRequestDispatcher("viewMedicalRecords.jsp").forward(request, response);
    }

    // Method to display all assigned records with an update option
    private void handleViewAssignedRecords(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User loggedDoctor = (User) request.getSession().getAttribute("loggedUser");

        if (loggedDoctor == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int doctorId = loggedDoctor.getId();
        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        List<MedicalRecord> medicalRecords = medicalRecordDao.getMedicalRecordsByServiceId(loggedDoctor.getServiceId());

        // Mark medical records as not new
        medicalRecordDao.markMedicalRecordsAsNotNewForDoctor(doctorId);

        // Update the new medical records count for the doctor
        updateNewMedicalRecordsCountForDoctor(request, doctorId);

        request.setAttribute("medicalRecords", medicalRecords);
        request.getRequestDispatcher("viewAssignedRecords.jsp").forward(request, response);
    }

    protected void handleUpdateMedicalRecord(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int recordId = Integer.parseInt(request.getParameter("id"));
        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        MedicalRecord medicalRecord = medicalRecordDao.getMedicalRecordById(recordId);

        // Récupérer l'image du patient en Base64
        int patientId = medicalRecord.getPatientId();
        String patientImageBase64 = medicalRecordDao.getImageByPatientId(patientId);

        // Récupérer le sexe du patient
        String patientSexe = medicalRecord.getSexe(); // Assurez-vous que cette ligne est présente

        // Définir les attributs pour la JSP
        request.setAttribute("medicalRecord", medicalRecord);
        request.setAttribute("patientImageBase64", patientImageBase64);
        request.setAttribute("patientSexe", patientSexe);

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

        // Mark consultations as not new
        consultationDao.markConsultationsAsNotNew(loggedInUser.getId());

        // Update the new consultation count for the patient
        updateNewConsultationCountForPatient(request, loggedInUser.getId());

        request.setAttribute("consultationRequests", patientRequests);
        request.getRequestDispatcher("patientConsultations.jsp").forward(request, response);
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

        int doctorId = loggedDoctor.getId();

        // Mark medical records as not new
        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        medicalRecordDao.markMedicalRecordsAsNotNewForDoctor(doctorId);

        // Update the new medical records count for the doctor
        updateNewMedicalRecordsCountForDoctor(request, doctorId);

        List<MedicalRecord> medicalRecords = medicalRecordDao.getMedicalRecordsByServiceId(loggedDoctor.getServiceId());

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
            if (account.getImage() != null) {
                String imageBase64 = Base64.getEncoder().encodeToString(account.getImage());
                request.setAttribute("imageBase64", imageBase64);
            }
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
        String password = request.getParameter("password");

        UserDaoImpl userDao = new UserDaoImpl();

        if ("doctor".equals(type)) {
            int idService = Integer.parseInt(request.getParameter("idService"));
            userDao.updateDoctor(id, cin, firstName, lastName, email, phoneNumber, password, idService);
        } else {
            String dateOfBirth = request.getParameter("dateOfBirth");
            String sexe = request.getParameter("sexe");
            byte[] imageBytes = null;

            Part filePart = request.getPart("image");
            if (filePart != null && filePart.getSize() > 0) {
                InputStream inputStream = filePart.getInputStream();
                imageBytes = inputStream.readAllBytes();
            }

            userDao.updatePatient(id, cin, firstName, lastName, email, phoneNumber, password, dateOfBirth, sexe, imageBytes);
        }

        response.sendRedirect("manageAccounts.do?type=" + type);
    }


    private void handleLogin(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        String cin = request.getParameter("cin");
        String password = request.getParameter("password");

        UserDaoImpl userDao = new UserDaoImpl();
        User user = userDao.verifyUser(cin, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("loggedUser", user); // Store the user object in session
            session.setAttribute("patientId", user.getId()); // Assuming `getId()` returns the patient ID

            String username;
            if (userDao.isAdmin(user)) {
                User admin = userDao.getAdminbyId(user.getId());
                username = admin.getFirstName() + " " + admin.getLastName();
            } else if (userDao.isPatient(user)) {
                username = user.getFirstName() + " " + user.getLastName();
            } else if (userDao.isDoctor(user)) {
                User doctor = userDao.getDoctorById(user.getId());
                username = doctor.getFirstName() + " " + doctor.getLastName();
                int serviceId = userDao.getServiceIdByUserId(user.getId());
                user.setServiceId(serviceId);
                session.setAttribute("serviceId", serviceId);
            } else {
                username = "Unknown";
            }
            session.setAttribute("username", username);

            if (userDao.isAdmin(user)) {
                // Get the count of N/A status consultation requests
                updateNaStatusCount(request);

                // Update the unpaid invoices count
                updateUnpaidInvoicesCount(request);

                request.getRequestDispatcher("adminHome.jsp").forward(request, response);
            } else if (userDao.isPatient(user)) {
                System.out.println("Patient logged in with ID: " + user.getId());

                // Update the new consultation count for the patient
                updateNewConsultationCountForPatient(request, user.getId());

                // Update the unpaid consultation count for the patient
                updateUnpaidConsultationCountForPatient(request, user.getId());

                request.getRequestDispatcher("patientHome.jsp").forward(request, response);
            } else if (userDao.isDoctor(user)) {
                int serviceId = userDao.getServiceIdByUserId(user.getId());
                user.setServiceId(serviceId);
                session.setAttribute("serviceId", serviceId); // Store the service ID in session

                // Update the new medical records count for the doctor
                updateNewMedicalRecordsCountForDoctor(request, user.getId());

                System.out.println("Doctor logged in with Service ID: " + serviceId);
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
            updateNaStatusCount(request); // Update the count after new request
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
                // Patient-specific fields
                String dateOfBirth = request.getParameter("dateOfBirth");
                String sexe = request.getParameter("sexe");
                Part filePart = request.getPart("image");
                InputStream inputStream = filePart.getInputStream();
                byte[] imageBytes = inputStream.readAllBytes();

                User user = new User();
                user.setCin(cin);
                user.setFirstName(firstName);
                user.setLastName(lastName);
                user.setEmail(email);
                user.setPhoneNumber(phoneNumber);
                user.setPassword(password);
                user.setDateOfBirth(dateOfBirth);
                user.setSexe(sexe);
                user.setImage(imageBytes);

                isAdded = userDao.addPatient(user);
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


    private void handleUpdateConsultationStatus(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int consultationId = Integer.parseInt(request.getParameter("id"));
        String newStatus = request.getParameter("status");
        String appointmentDate = request.getParameter("appointmentDate");
        String appointmentTime = request.getParameter("appointmentTime");

        // Validation basique des entrées
        if (appointmentDate == null || appointmentTime == null || appointmentDate.isEmpty() || appointmentTime.isEmpty()) {
            request.setAttribute("errorMessage", "Appointment date and time must be provided.");
            request.getRequestDispatcher("consultationDetails.jsp").forward(request, response);
            return;
        }

        // Validation de la date
        try {
            LocalDateTime selectedDateTime = LocalDateTime.parse(appointmentDate + "T" + appointmentTime);
            LocalDateTime now = LocalDateTime.now();

            if (selectedDateTime.isBefore(now)) {
                request.setAttribute("errorMessage", "Cannot set appointment date in the past.");
                request.getRequestDispatcher("consultationDetails.jsp").forward(request, response);
                return;
            }

            String fullAppointmentDateTime = appointmentDate + " " + appointmentTime;

            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            if (consultationDao.isAppointmentTaken(consultationId, fullAppointmentDateTime)) {
                request.setAttribute("errorMessage", "This date and time are already assigned to another consultation.");
                request.getRequestDispatcher("consultationDetails.jsp").forward(request, response);
                return;
            }

            boolean isUpdated = consultationDao.updateConsultationStatusWithDate(consultationId, newStatus, fullAppointmentDateTime);

            if (isUpdated) {
                updateNaStatusCount(request);

                if ("Valide".equals(newStatus) || "Non valide".equals(newStatus)) {
                    int patientId = consultationDao.getConsultationRequestById(consultationId).getPatientId();
                    updateNewConsultationCountForPatient(request, patientId);
                }

                updateUnpaidInvoicesCount(request);
                response.sendRedirect("manageConsultations.do");
            } else {
                request.setAttribute("errorMessage", "Failed to update consultation status.");
                request.getRequestDispatcher("consultationDetails.jsp").forward(request, response);
            }
        } catch (DateTimeParseException e) {
            request.setAttribute("errorMessage", "Invalid date or time format.");
            request.getRequestDispatcher("consultationDetails.jsp").forward(request, response);
        }
    }

    private void updateNaStatusCount(HttpServletRequest request) {
        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
        int naStatusCount = consultationDao.getConsultationRequestsByStatus("N/A").size();
        HttpSession session = request.getSession();
        session.setAttribute("naStatusCount", naStatusCount);
    }

    private void updateNewConsultationCountForPatient(HttpServletRequest request, int patientId) {
        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
        int newConsultationCount = consultationDao.getNewConsultationRequestsCountByPatientId(patientId);
        HttpSession session = request.getSession();
        session.setAttribute("newConsultationCount", newConsultationCount);
    }

    private void handleManageMedicalRecords(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
        List<ConsultationRequest> validRequests = consultationDao.getValidConsultationRequests();

        request.setAttribute("consultationRequests", validRequests);
        request.getRequestDispatcher("manageMedicalRecords.jsp").forward(request, response);
    }

    private void handleManageServices(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Créer un objet DAO pour interagir avec la base de données
        ServiceDaoImpl serviceDao = new ServiceDaoImpl();

        // Récupérer tous les services médicaux depuis la base de données
        List<ServiceMedical> services = serviceDao.getAllServices();

        // Vérifier si la liste des services est vide ou contient des données
        if (services != null && !services.isEmpty()) {
            // Afficher un message dans la console indiquant que des services ont été récupérés
            System.out.println("Services récupérés :");

            // Parcourir la liste des services et afficher les détails de chaque service dans la console
            for (ServiceMedical service : services) {
                System.out.println("ID: " + service.getId() + ", Nom: " + service.getNomService());
            }
        } else {
            // Afficher un message dans la console indiquant qu'aucun service n'a été récupéré
            System.out.println("Aucun service récupéré depuis la base de données.");
        }

        // Ajouter la liste des services à la requête pour qu'elle soit accessible dans la JSP
        request.setAttribute("services", services);

        // Rediriger vers la JSP pour afficher la liste des services
        request.getRequestDispatcher("/manageServices.jsp").forward(request, response);
    }
    private void handleDeleteService(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int serviceId = Integer.parseInt(request.getParameter("id"));
        System.out.println("Deleting service with ID: " + serviceId);
        ServiceDaoImpl serviceDao = new ServiceDaoImpl();
        boolean isDeleted = serviceDao.deleteServiceById(serviceId);

        if (isDeleted) {
            request.setAttribute("successMessage", "Service deleted successfully.");
            System.out.println("Service deleted successfully.");
        } else {
            // Message d'erreur plus explicite
            request.setAttribute("errorMessage", "Error deleting service. Please ensure that consultations, doctors, and medical records are properly updated.");
            System.out.println("Error deleting service.");
        }

        // Redirection après la tentative de suppression
        handleManageServices(request, response);
    }

    private void handleEditServiceForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int serviceId = Integer.parseInt(request.getParameter("id"));
        ServiceDaoImpl serviceDao = new ServiceDaoImpl();
        ServiceMedical service = serviceDao.getServiceById(serviceId);

        if (service != null) {
            request.setAttribute("service", service);
            request.getRequestDispatcher("editServiceForm.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Service not found.");
            request.getRequestDispatcher("manageServices.jsp").forward(request, response);
        }
    }

    private void handleAddService(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nomService = request.getParameter("nomService");
        double price = Double.parseDouble(request.getParameter("price"));

        ServiceDaoImpl serviceDao = new ServiceDaoImpl();
        boolean isAdded = serviceDao.addService(nomService, price);

        if (isAdded) {
            request.setAttribute("successMessage", "Service added successfully.");
        } else {
            request.setAttribute("errorMessage", "Failed to add service.");
        }

        response.sendRedirect(request.getContextPath() + "/manageServices.do");
    }

    private void handleUpdateService(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Récupérer l'ID du service à partir des paramètres de la requête
        int serviceId = Integer.parseInt(request.getParameter("id"));

        // Récupérer le nom du service à partir des paramètres de la requête
        String nomService = request.getParameter("nomService");

        // Récupérer le prix du service à partir des paramètres de la requête et le convertir en double
        double price = Double.parseDouble(request.getParameter("price"));

        // Créer un objet DAO pour interagir avec la base de données
        ServiceDaoImpl serviceDao = new ServiceDaoImpl();

        // Mettre à jour le service dans la base de données avec les nouvelles informations
        boolean isUpdated = serviceDao.updateService(serviceId, nomService, price);

        // Vérifier si la mise à jour a réussi
        if (isUpdated) {
            // Définir un message de succès si la mise à jour a réussi
            request.setAttribute("successMessage", "Service updated successfully.");
        } else {
            // Définir un message d'erreur si la mise à jour a échoué
            request.setAttribute("errorMessage", "Failed to update service.");
        }

        // Rediriger l'utilisateur vers la page de gestion des services
        response.sendRedirect(request.getContextPath() + "/manageServices.do");
    }

    private void handleGenerateInvoice(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int consultationId = Integer.parseInt(request.getParameter("consultationId"));
            System.out.println("Generating invoice for consultation ID: " + consultationId);

            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            ServiceDaoImpl serviceDao = new ServiceDaoImpl();

            int serviceId = consultationDao.getServiceIdByConsultationId(consultationId);
            System.out.println("Service ID: " + serviceId);

            double servicePrice = serviceDao.getServicePriceById(serviceId);
            System.out.println("Service Price: " + servicePrice);

            boolean isUpdated = consultationDao.updateConsultationPrice(consultationId, servicePrice);
            System.out.println("Consultation price updated: " + isUpdated);

            if (isUpdated) {
                int patientId = consultationDao.getConsultationRequestById(consultationId).getPatientId();
                updateUnpaidConsultationCountForPatient(request, patientId);
                response.sendRedirect("manageInvoices.do");
            } else {
                request.setAttribute("errorMessage", "Failed to generate invoice.");
                request.getRequestDispatcher("manageInvoices.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while generating the invoice.");
            request.getRequestDispatcher("manageInvoices.jsp").forward(request, response);
        }
    }

    private void updateUnpaidInvoicesCount(HttpServletRequest request) {
        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
        int unpaidInvoicesCount = consultationDao.getUnpaidInvoicesCount();
        HttpSession session = request.getSession();
        session.setAttribute("unpaidInvoicesCount", unpaidInvoicesCount);
    }

    private void updateNewMedicalRecordsCountForDoctor(HttpServletRequest request, int doctorId) {
        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        int newMedicalRecordsCount = medicalRecordDao.getNewMedicalRecordsCountForDoctor(doctorId);
        HttpSession session = request.getSession();
        session.setAttribute("newMedicalRecordsCount", newMedicalRecordsCount);
    }
    
    protected void serveImage(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int patientId = Integer.parseInt(request.getParameter("patientId"));
        MedicalRecordDaoImpl medicalRecordDao = new MedicalRecordDaoImpl();
        String base64Image = medicalRecordDao.getImageByPatientId(patientId); // Récupérer l'image en Base64

        if (base64Image != null) {
            response.setContentType("application/json"); // Définir le type de contenu JSON
            response.setCharacterEncoding("UTF-8"); // Définir l'encodage
            response.getWriter().write("{\"image\":\"" + base64Image + "\"}"); // Retourner l'image en Base64 dans un objet JSON
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND); // 404 si l'image n'est pas trouvée
        }
    }

}

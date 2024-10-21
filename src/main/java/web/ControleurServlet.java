package web;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import dao.ConsultationRequestDaoImpl;
import dao.UserDaoImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import metier.entities.ConsultationRequest;
import metier.entities.User;

public class ControleurServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        // Existing path handlers...
        if (path.equals("/login.do")) {
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else if (path.equals("/register.do")) {
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } else if (path.equals("/requestConsultation.do")) {
            request.getRequestDispatcher("requestConsultation.jsp").forward(request, response);
        } else if (path.equals("/manageConsultations.do")) {
            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            List<ConsultationRequest> requests = consultationDao.getAllConsultationRequests();
            request.setAttribute("consultationRequests", requests);
            request.getRequestDispatcher("manageConsultations.jsp").forward(request, response);
        } else if (path.equals("/viewConsultationDetails.do")) {
            // Handle viewing consultation details
            int consultationId = Integer.parseInt(request.getParameter("id"));
            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            ConsultationRequest consultationDetails = consultationDao.getConsultationRequestById(consultationId);
            request.setAttribute("consultationDetails", consultationDetails);
            request.getRequestDispatcher("consultationDetails.jsp").forward(request, response);
        } else if (path.equals("/viewPatientConsultations.do")) {
            // Handle viewing patient's consultations
            User loggedInUser = (User) request.getSession().getAttribute("loggedUser");

            if (loggedInUser == null || !new UserDaoImpl().isPatient(loggedInUser)) {
                response.sendRedirect("login.jsp");
                return;
            }

            // Fetch the patient's consultation requests using their ID
            ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();
            List<ConsultationRequest> patientRequests = consultationDao.getConsultationRequestsByPatientId(loggedInUser.getId());
            request.setAttribute("consultationRequests", patientRequests);
            request.getRequestDispatcher("patientConsultations.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "The requested resource is not available.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        System.out.println("Session ID: " + request.getSession().getId());
        System.out.println("User in session: " + request.getSession().getAttribute("loggedUser"));

        if (path.equals("/login")) {
            handleLogin(request, response);
        } else if (path.equals("/register.do")) {
            handleRegistration(request, response);
        } else if (path.equals("/submitConsultationRequest")) {
            handleConsultationRequest(request, response);
        } else if (path.equals("/updateConsultationStatus.do")) {
            handleConsultationStatusUpdate(request, response);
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

    private void handleRegistration(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Registration logic remains as in your previous code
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
        // Get the consultation ID from the request
        int consultationId = Integer.parseInt(request.getParameter("id"));
        // Get the new status from the form
        String newStatus = request.getParameter("status");

        // Create an instance of ConsultationRequestDaoImpl to access the database
        ConsultationRequestDaoImpl consultationDao = new ConsultationRequestDaoImpl();

        // Update the consultation status using the ID
        boolean isUpdated = consultationDao.updateConsultationStatusById(consultationId, newStatus);

        if (isUpdated) {
            request.setAttribute("successMessage", "Consultation status updated successfully.");
        } else {
            request.setAttribute("errorMessage", "Failed to update consultation status.");
        }

        // Redirect or forward to the consultation management page after the update
        List<ConsultationRequest> requests = consultationDao.getAllConsultationRequests();
        request.setAttribute("consultationRequests", requests);
        request.getRequestDispatcher("manageConsultations.jsp").forward(request, response);
    }

}

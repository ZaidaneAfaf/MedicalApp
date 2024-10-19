package web;

import java.io.IOException;

import dao.ConsultationRequestDaoImpl;
import dao.UserDaoImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import metier.entities.User;

public class ControleurServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        // Route the request to the appropriate page based on the URL path
        if (path.equals("/login.do")) {
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else if (path.equals("/register.do")) {
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } else if (path.equals("/requestConsultation.do")) {
            request.getRequestDispatcher("requestConsultation.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "The requested resource is not available.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        System.out.println("Session ID: " + request.getSession().getId());
        System.out.println("User in session: " + request.getSession().getAttribute("loggedUser"));

        // Handle the login logic
         if (path.equals("/login")) {
            // Handle login logic
            String cin = request.getParameter("cin");
            String password = request.getParameter("password");

            UserDaoImpl userDao = new UserDaoImpl();
            User user = userDao.verifyUser(cin, password);

            if (user != null) {
                // Store the user object in the session
                request.getSession().setAttribute("loggedUser", user);

                // Logging for debugging purposes
                System.out.println("User stored in session: " + user.getCin());

                // Redirect based on user role (or just to patient home for simplicity)
                if (userDao.isPatient(user)) {
                    request.getRequestDispatcher("patientHome.jsp").forward(request, response);
                } else if (userDao.isDoctor(user)) {
                    request.getRequestDispatcher("doctorHome.jsp").forward(request, response);
                } else if (userDao.isAdmin(user)) {
                    request.getRequestDispatcher("adminHome.jsp").forward(request, response);
                }
            } else {
                // Invalid login
                request.setAttribute("errorMessage", "Invalid CIN or password.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

            System.out.println("Session ID: " + request.getSession().getId());
            System.out.println("User in session: " + request.getSession().getAttribute("loggedUser"));



        // Handle registration logic
        } else if (path.equals("/register.do")) {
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
            }

        // Handle consultation request form submission
        }else if (path.equals("/submitConsultationRequest")) {
            // Retrieve the logged-in user from the session
            User user = (User) request.getSession().getAttribute("loggedUser");

            // Ensure that the user is logged in
            if (user == null) {
                System.out.println("No user found in session");
                request.setAttribute("errorMessage", "You need to be logged in to submit a consultation request.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            // Get form data
            int idService = Integer.parseInt(request.getParameter("id_service"));
            int mutuelle = Integer.parseInt(request.getParameter("mutuelle")); // Change to integer
            String status = "N/A"; // Set default status

            // Debugging prints
            System.out.println("Selected Service ID: " + idService);
            System.out.println("Mutuelle: " + mutuelle);

            // Save the consultation request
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






    }
}

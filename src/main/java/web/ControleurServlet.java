package web;

import java.io.IOException;
import dao.ProduitDaoImpl;
import dao.UserDaoImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import metier.entities.User;

public class ControleurServlet extends HttpServlet {
    @Override
    public void init() throws ServletException {
        new ProduitDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        if (path.equals("/login.do")) {
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else if (path.equals("/register.do")) {
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "The requested resource is not available.");
        }
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        if (path.equals("/login")) {
            // Handle login logic
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            UserDaoImpl userDao = new UserDaoImpl();
            User user = userDao.verifyUser(username, password);

            // Add logging
            System.out.println("Username: " + username);
            System.out.println("Password: " + password);
            System.out.println("User object: " + user);

            if (user != null) {
                // Determine whether the user is a patient, doctor, or admin based on which table they exist in
                if (userDao.isPatient(user)) {
                    System.out.println("User is a patient");
                    request.setAttribute("username", user.getUsername());
                    request.getRequestDispatcher("patientHome.jsp").forward(request, response);
                } else if (userDao.isDoctor(user)) {
                    System.out.println("User is a doctor");
                    request.getRequestDispatcher("doctorHome.jsp").forward(request, response);
                } else if (userDao.isAdmin(user)) {
                    System.out.println("User is an admin");
                    request.getRequestDispatcher("adminHome.jsp").forward(request, response);
                } else {
                    request.setAttribute("errorMessage", "Invalid user type.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }
            } else {
                System.out.println("Invalid username or password");
                request.setAttribute("errorMessage", "Invalid username or password.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        
    
        } else if (path.equals("/register.do")) {
            // Handle registration logic
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");
            String firstName = request.getParameter("first_name");
            String lastName = request.getParameter("last_name");
            String phoneNumber = request.getParameter("phone_number");

            if (username == null || password == null || confirmPassword == null || email == null || firstName == null || lastName == null || phoneNumber == null) {
                request.setAttribute("errorMessage", "All fields are required.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            } else if (!password.equals(confirmPassword)) {
                request.setAttribute("errorMessage", "Passwords do not match.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            } else {
                User user = new User();
                user.setUsername(username);
                user.setPassword(password); // Remember to hash passwords for security
                user.setEmail(email);
                user.setFirstName(firstName);
                user.setLastName(lastName);
                user.setPhoneNumber(phoneNumber);

                UserDaoImpl userDao = new UserDaoImpl();
                boolean isUserAdded = userDao.addPatient(user);

                if (isUserAdded) {
                    request.getRequestDispatcher("registerSuccess.jsp").forward(request, response);
                } else {
                    request.setAttribute("errorMessage", "Username or email already exists or an error occurred.");
                    request.getRequestDispatcher("register.jsp").forward(request, response);
                }
            }
        }
    }
}
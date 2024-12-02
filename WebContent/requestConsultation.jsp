<%@ page import="java.util.List" %>
<%@ page import="dao.ServiceDaoImpl" %>
<%@ page import="metier.entities.ServiceMedical" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
</head>
<body class="bg-gradient-to-r from-[#E3F2FD] via-[#5271FF] to-[#E3F2FD] min-h-screen flex flex-col">

    <!-- Particles Background -->
    <div id="particles-js"></div>

    <!-- Navigation Bar -->
    <nav class="bg-gray-100 bg-opacity-70 shadow-md sticky top-0 z-50 animate-slide-down">
        <div class="container mx-auto px-4 py-4 flex justify-between items-center">
            <!-- Logo et titre avec alignement -->
            <div class="flex items-center space-x-4">
                <img src="${pageContext.request.contextPath}/autrec.png" alt="Hospital Logo" class="w-24 h-24 object-contain">
                <a href="#" class="text-gray-800 text-2xl font-bold">PatientHome</a>
            </div>
            <!-- Liens de gauche -->
            <div class="flex space-x-6">
                <a href="${pageContext.request.contextPath}/viewMedicalRecords.do"
                   class="text-gray-800 hover:underline transition-transform transform hover:scale-105">
                    Consult Medical Record
                </a>
                <a href="viewPatientConsultations.do"
                   class="text-gray-800 hover:underline transition-transform transform hover:scale-105 relative">
                    View My Consultations
                    <c:if test="${sessionScope.newConsultationCount > 0}">
                        <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                            ${sessionScope.newConsultationCount}
                        </span>
                    </c:if>
                </a>
                <a href="requestConsultation.jsp"
                   class="text-gray-800 hover:underline transition-transform transform hover:scale-105">
                    Request Consultation
                </a>
                <a href="payInvoice.do"
                   class="text-gray-800 hover:underline transition-transform transform hover:scale-105 relative">
                    Pay Invoice
                    <c:if test="${sessionScope.unpaidInvoicesCount > 0}">
                        <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                            ${sessionScope.unpaidInvoicesCount}
                        </span>
                    </c:if>
                </a>
            </div>
            <!-- Lien de droite -->
            <div>
                <a href="logout.jsp"
                   class="text-gray-800 hover:underline transition-transform transform hover:scale-105">
                    Logout
                </a>
            </div>
        </div>
    </nav>

    <!-- Contenu principal -->
    <div class="flex-grow flex items-center justify-center p-6">
        <div class="bg-white shadow-2xl rounded-2xl p-8 w-full max-w-md animate-fade-in">
            <h2 class="text-2xl font-bold mb-6 text-gray-800 text-center">Request a Consultation</h2>

            <form action="${pageContext.request.contextPath}/submitConsultationRequest" method="post">
                <div class="mb-6">
                    <label for="id_service" class="block text-sm font-medium text-gray-700">Select Service</label>
                    <select id="id_service" name="id_service" class="mt-1 block w-full p-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-gray-500 focus:border-gray-500 transition duration-200 ease-in-out hover:ring-2 hover:ring-gray-500" required>
                        <%
                            // Fetch the available services from the database
                            ServiceDaoImpl serviceDao = new ServiceDaoImpl();
                            List<ServiceMedical> services = serviceDao.getAllServices();

                            // Loop through each service and create an option in the dropdown
                            for (ServiceMedical service : services) {
                        %>
                        <option value="<%= service.getId() %>"><%= service.getNomService() %></option>
                        <%
                            }
                        %>
                    </select>
                </div>

                <div class="mb-6">
                    <label for="mutuelle" class="block text-sm font-medium text-gray-700">Do you have mutual insurance?</label>
                    <select id="mutuelle" name="mutuelle" class="mt-1 block w-full p-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-gray-500 focus:border-gray-500 transition duration-200 ease-in-out hover:ring-2 hover:ring-gray-500" required>
                        <option value="1">Yes</option>
                        <option value="0">No</option>
                    </select>
                </div>

                <button type="submit" class="w-full bg-gray-500 text-white py-3 rounded-lg shadow-lg transition-all transform hover:bg-gray-600 hover:-translate-y-1 hover:shadow-xl focus:outline-none focus:ring-4 focus:ring-gray-500">
                    Submit Request
                </button>
            </form>

            <div class="text-center mt-6">
                <a href="${pageContext.request.contextPath}/patientHome.jsp"
                   class="text-gray-800 hover:text-gray-600 hover:underline transition-all transform hover:scale-105">
                    Back to Home
                </a>
            </div>
        </div>
    </div>

    <!-- Script to mark consultations as viewed -->
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const viewConsultationsLink = document.querySelector('a[href="viewPatientConsultations.do"]');
            viewConsultationsLink.addEventListener('click', function() {
                fetch('${pageContext.request.contextPath}/markConsultationsAsViewed.do', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: JSON.stringify({ patientId: ${sessionScope.patientId} })
                }).then(response => response.json())
                  .then(data => {
                      if (data.success) {
                          // Remove the notification badge
                          const notificationBadge = viewConsultationsLink.querySelector('span');
                          if (notificationBadge) {
                              notificationBadge.remove();
                          }
                      }
                  });
            });
        });
    </script>
    
        <!-- Footer Section -->
    <footer class="bg-gray-100 bg-opacity-70 shadow-md py-2 text-center text-sm">
        <div class="container mx-auto flex justify-between items-center px-4">
            <span class="text-black">Phone Number: +123 456 7890</span>
            <span class="text-black">Email Address: contact@example.com</span>
            <a href="privacyPolicy.jsp" class="text-black hover:underline">Privacy Policy</a>
        </div>
    </footer>
</body>
</html>

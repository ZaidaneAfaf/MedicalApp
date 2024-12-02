<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
<title>Card Details</title>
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
                    <c:if test="${sessionScope.newConsultationCount gt 0}">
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
                    <c:if test="${sessionScope.unpaidInvoicesCount gt 0}">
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
        <div class="bg-white shadow-md rounded-lg p-8 w-full max-w-md animate-fade-in">
            <h2 class="text-2xl font-bold mb-6 text-gray-800 text-center">Enter Card Details</h2>
            <form method="post" action="${pageContext.request.contextPath}/processCardPayment.do">
                <input type="hidden" name="consultationId" value="${param.consultationId}" />
                <div class="mb-6">
                    <label for="cardNumber" class="block text-sm font-medium text-gray-700">Card Number</label>
                    <input type="text" id="cardNumber" name="cardNumber" class="mt-1 block w-full p-3 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 transition duration-200 ease-in-out hover:ring-2 hover:ring-indigo-500" required>
                </div>
                <div class="mb-6">
                    <label for="expiryDate" class="block text-sm font-medium text-gray-700">Expiry Date</label>
                    <input type="month" id="expiryDate" name="expiryDate" class="mt-1 block w-full p-3 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 transition duration-200 ease-in-out hover:ring-2 hover:ring-indigo-500" required>
                </div>
                <div class="mb-6">
                    <label for="cvv" class="block text-sm font-medium text-gray-700">CVV</label>
                    <input type="text" id="cvv" name="cvv" class="mt-1 block w-full p-3 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 transition duration-200 ease-in-out hover:ring-2 hover:ring-indigo-500" maxlength="3" required>
                </div>
                <button type="submit" class="bg-blue-500 text-white px-6 py-3 rounded-md shadow-lg transition-all transform hover:bg-blue-600 hover:-translate-y-1 hover:shadow-xl focus:outline-none focus:ring-4 focus:ring-blue-500 w-full">
                    Pay Now
                </button>
            </form>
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

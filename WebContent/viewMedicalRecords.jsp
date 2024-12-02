<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Medical Records</title>
    <!-- Ajout de Tailwind CSS via CDN -->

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
    <div class="flex-grow flex items-center justify-center p-8">
        <div class="bg-white shadow-2xl rounded-2xl p-8 w-full max-w-4xl opacity-0 animate-fade-in">
            <h2 class="text-2xl font-bold mb-6 text-gray-800 text-center">My Medical Records</h2>

            <!-- Table des enregistrements -->
            <c:if test="${not empty medicalRecords}">
                <table class="min-w-full bg-white border border-gray-300 rounded-lg shadow-md overflow-hidden">
                    <thead class="bg-gray-600 text-white">
                        <tr>
                            <th class="py-3 px-4 text-left">Treatments</th>
                            <th class="py-3 px-4 text-left">Remarks</th>
                            <th class="py-3 px-4 text-left">Medical History</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="record" items="${medicalRecords}">
                            <tr class="border-b border-gray-300 hover:bg-gray-100 transition-colors">
                                <td class="py-3 px-4">${record.traitements}</td>
                                <td class="py-3 px-4">${record.remarques}</td>
                                <td class="py-3 px-4">${record.antecedentsMedicaux}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
            <c:if test="${empty medicalRecords}">
                <p class="text-gray-600 text-center animate-fade-in">No medical records found.</p>
            </c:if>

            <!-- Bouton retour -->
            <div class="text-center mt-6">
                <a href="${pageContext.request.contextPath}/patientHome.jsp"
                   class="bg-gray-600 text-white px-6 py-3 rounded-lg shadow-lg hover:bg-gray-700 transition-all transform hover:-translate-y-1 hover:shadow-xl">
                    Back to Home
                </a>
            </div>
        </div>
    </div>


    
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

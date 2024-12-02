<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Invoice</title>
</head>
<body class="bg-gradient-to-r from-[#E3F2FD] via-[#5271FF] to-[#E3F2FD] min-h-screen flex flex-col">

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
        <div class="bg-white shadow-md rounded-lg p-8 w-full max-w-4xl animate-fade-in">
            <h2 class="text-2xl font-bold mb-6 text-gray-800 text-center">My Invoice</h2>

            <c:if test="${not empty consultations}">
                <table class="min-w-full bg-white">
                    <thead>
                        <tr>
                            <th class="py-2 px-4 border-b border-gray-200 bg-gray-50 text-left text-xs leading-4 font-medium text-gray-500 uppercase tracking-wider">Service Name</th>
                            <th class="py-2 px-4 border-b border-gray-200 bg-gray-50 text-left text-xs leading-4 font-medium text-gray-500 uppercase tracking-wider">Date</th>
                            <th class="py-2 px-4 border-b border-gray-200 bg-gray-50 text-left text-xs leading-4 font-medium text-gray-500 uppercase tracking-wider">Price</th>
                            <th class="py-2 px-4 border-b border-gray-200 bg-gray-50 text-left text-xs leading-4 font-medium text-gray-500 uppercase tracking-wider">Status</th>
                            <th class="py-2 px-4 border-b border-gray-200 bg-gray-50 text-left text-xs leading-4 font-medium text-gray-500 uppercase tracking-wider">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="consultation" items="${consultations}">
                            <tr>
                                <td class="py-2 px-4 border-b border-gray-200 whitespace-no-wrap">${consultation.serviceName}</td>
                                <td class="py-2 px-4 border-b border-gray-200 whitespace-no-wrap">${consultation.dateRequest}</td>
                                <td class="py-2 px-4 border-b border-gray-200 whitespace-no-wrap">${consultation.price} MAD</td>
                                <td class="py-2 px-4 border-b border-gray-200 whitespace-no-wrap">${consultation.statusPayment}</td>
                                <td class="py-2 px-4 border-b border-gray-200 whitespace-no-wrap">
                                    <c:if test="${consultation.statusPayment == 'Unpaid'}">
                                        <form method="get" action="${pageContext.request.contextPath}/cardDetails.do">
                                            <input type="hidden" name="consultationId" value="${consultation.id}" />
                                            <button type="submit" class="bg-blue-500 text-white px-4 py-2 rounded-md shadow-lg transition-all transform hover:bg-blue-600 hover:-translate-y-1 hover:shadow-xl focus:outline-none focus:ring-4 focus:ring-blue-500">
                                                Pay
                                            </button>
                                        </form>
                                    </c:if>
                                    <c:if test="${consultation.statusPayment == 'Paid'}">
                                        <span class="text-green-500">Paid</span>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
            <c:if test="${empty consultations}">
                <p class="text-center text-gray-600">No consultations available for payment.</p>
            </c:if>

            <div class="text-center mt-6">
                <a href="${pageContext.request.contextPath}/patientHome.jsp"
                   class="bg-blue-500 text-white px-6 py-3 rounded-md shadow-lg transition-all transform hover:bg-blue-600 hover:-translate-y-1 hover:shadow-xl focus:outline-none focus:ring-4 focus:ring-blue-500">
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
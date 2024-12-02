<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient Home</title>
    <style>
        .nav-gradient {
            background: linear-gradient(to right, #E3F2FD, #5271FF, #E3F2FD);
        }
    </style>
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
                <a href="#" class="text-black text-2xl font-bold">PatientHome</a>
            </div>
            <!-- Liens de gauche -->
            <div class="flex space-x-6">
                <a href="${pageContext.request.contextPath}/viewMedicalRecords.do"
                   class="text-black hover:underline transition-transform transform hover:scale-105">
                    Consult Medical Record
                </a>
                <a href="viewPatientConsultations.do"
                   class="text-black hover:underline transition-transform transform hover:scale-105 relative">
                    View My Consultations
                    <c:if test="${sessionScope.newConsultationCount > 0}">
                        <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                            ${sessionScope.newConsultationCount}
                        </span>
                    </c:if>
                </a>
                <a href="requestConsultation.jsp"
                   class="text-black hover:underline transition-transform transform hover:scale-105">
                    Request Consultation
                </a>
                <a href="payInvoice.do"
                   class="text-black hover:underline transition-transform transform hover:scale-105 relative">
                    Pay Invoice
                    <c:if test="${sessionScope.unpaidConsultationCount > 0}">
                        <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                            ${sessionScope.unpaidConsultationCount}
                        </span>
                    </c:if>
                </a>
            </div>
            <!-- Lien de droite -->
            <div>
                <a href="logout.jsp"
                   class="text-black hover:underline transition-transform transform hover:scale-105">
                    Logout
                </a>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="flex-grow">
        <!-- Welcome Section -->
        <div class="container mx-auto text-center py-10 opacity-0 animate-fade-in">
            <h1 class="text-4xl font-bold text-gray-800">Welcome, ${username}</h1>
            <p class="mt-4 text-lg text-gray-600">Discover resources to improve your health and well-being.</p>
        </div>

        <!-- Notifications Section -->
        <div class="container mx-auto mt-10">
            <c:if test="${not empty sessionScope.newConsultationCount && sessionScope.newConsultationCount > 0}">
                <div class="bg-yellow-100 border-l-4 border-yellow-500 text-yellow-700 p-4" role="alert">
                    <p class="font-bold">New Notification</p>
                    <p>You have ${sessionScope.newConsultationCount} new consultation(s). Please check your consultations.</p>
                </div>
            </c:if>
            <c:if test="${not empty sessionScope.unpaidConsultationCount && sessionScope.unpaidConsultationCount > 0}">
                <div class="bg-yellow-100 border-l-4 border-yellow-500 text-yellow-700 p-4 mt-4" role="alert">
                    <p class="font-bold">New Notification</p>
                    <p>You have ${sessionScope.unpaidConsultationCount} new consultation(s) awaiting payment.</p>
                </div>
            </c:if>
        </div>

        <!-- Cards Section -->
        <div class="container mx-auto grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-6 px-4 mb-10 opacity-0 animate-fade-in delay-300">
            <!-- Card 1 -->
            <div class="bg-white rounded-lg shadow-md p-6 hover:shadow-xl transform hover:-translate-y-2 transition-all">
                <h3 class="text-xl font-semibold text-gray-800">Healthy Eating</h3>
                <p class="mt-2 text-gray-600">Learn tips on maintaining a balanced diet to boost your energy and improve your overall health.</p>
            </div>
            <!-- Card 2 -->
            <div class="bg-white rounded-lg shadow-md p-6 hover:shadow-xl transform hover:-translate-y-2 transition-all">
                <h3 class="text-xl font-semibold text-gray-800">Exercise Regularly</h3>
                <p class="mt-2 text-gray-600">Discover simple exercises to keep your body fit and your mind sharp.</p>
            </div>
            <!-- Card 3 -->
            <div class="bg-white rounded-lg shadow-md p-6 hover:shadow-xl transform hover:-translate-y-2 transition-all">
                <h3 class="text-xl font-semibold text-gray-800">Mental Health</h3>
                <p class="mt-2 text-gray-600">Explore techniques to manage stress and promote mindfulness in your life.</p>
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

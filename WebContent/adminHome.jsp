<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Home</title>
</head>
<body class="min-h-screen flex flex-col bg-gradient-to-r from-[#E3F2FD] via-[#5271FF] to-[#E3F2FD]">

    <!-- Particles Background -->
    <div id="particles-js"></div>

    <!-- Logo en haut à gauche -->
    <div class="absolute top-4 left-4">
        <img src="${pageContext.request.contextPath}/autrec.png" alt="Hospital Logo" class="w-48 h-48 object-contain">
    </div>

    <!-- Main Content -->
    <div class="flex-grow flex items-center justify-center p-6">
        <div class="bg-white shadow-lg rounded-lg p-8 w-full max-w-md text-center opacity-0 translate-y-6 transition-transform duration-700 ease-out transform animate-fade-in">
            <!-- Titre -->
            <h2 class="text-3xl font-bold text-gray-800 mb-4">Welcome, ${sessionScope.username}</h2>
            <p class="text-gray-600 mb-6">This is your home page as an admin.</p>

            <!-- Liste de liens -->
            <ul class="space-y-4">
                <li>
                    <a href="${pageContext.request.contextPath}/manageAccounts.do" class="block w-full bg-[#5271FF] text-white font-semibold py-3 rounded-lg shadow-md hover:bg-[#4a62cc] hover:shadow-lg transform hover:-translate-y-1 transition-all">
                        Manage Accounts
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/manageConsultations.do" class="block w-full bg-[#5271FF] text-white font-semibold py-3 rounded-lg shadow-md hover:bg-[#4a62cc] hover:shadow-lg transform hover:-translate-y-1 transition-all relative">
                        Manage Consultations
                        <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                            ${sessionScope.naStatusCount}
                        </span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/manageMedicalRecords.do" class="block w-full bg-[#5271FF] text-white font-semibold py-3 rounded-lg shadow-md hover:bg-[#4a62cc] hover:shadow-lg transform hover:-translate-y-1 transition-all">
                        Manage Medical Records
                    </a>
                </li>
                <li>
                    <a href="manageInvoices.do" class="block w-full bg-[#5271FF] text-white font-semibold py-3 rounded-lg shadow-md hover:bg-[#4a62cc] hover:shadow-lg transform hover:-translate-y-1 transition-all relative">
                        Manage Invoices
                        <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                            ${sessionScope.unpaidInvoicesCount}
                        </span>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/manageServices.do" class="block w-full bg-[#5271FF] text-white font-semibold py-3 rounded-lg shadow-md hover:bg-[#4a62cc] hover:shadow-lg transform hover:-translate-y-1 transition-all">
                        Manage Medical Services
                    </a>
                </li>
                <li>
                    <a href="logout.jsp" class="block w-full bg-gray-200 text-gray-700 font-semibold py-3 rounded-lg shadow-md hover:bg-gray-300 hover:shadow-lg transform hover:-translate-y-1 transition-all">
                        Logout
                    </a>
                </li>
            </ul>
        </div>
    </div>

</body>
</html>

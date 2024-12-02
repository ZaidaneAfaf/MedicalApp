<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Doctor Home</title>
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
        <div class="bg-white shadow-md rounded-lg p-8 w-full max-w-md text-center animate-fade-in">
            <h2 class="text-3xl font-bold mb-4 text-gray-800">Welcome Doctor, ${sessionScope.username}</h2>
            <p class="text-gray-600 mb-6">This is your home page as a doctor.</p>

            <ul class="space-y-4">
                <li>
                    <a href="${pageContext.request.contextPath}/viewPatientRecords.do" class="block w-full bg-[#5271FF] text-white font-semibold py-3 rounded-lg shadow-md hover:bg-[#4a62cc] hover:shadow-lg transform hover:-translate-y-1 transition-all relative">
                        View Patient Medical Records
                        <c:if test="${not empty sessionScope.newMedicalRecordsCount && sessionScope.newMedicalRecordsCount > 0}">
                            <span class="absolute top-0 right-0 bg-red-500 text-white font-bold py-1 px-2 rounded-full">
                                ${sessionScope.newMedicalRecordsCount}
                            </span>
                        </c:if>
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/viewAssignedRecords.do" class="block w-full bg-[#5271FF] text-white font-semibold py-3 rounded-lg shadow-md hover:bg-[#4a62cc] hover:shadow-lg transform hover:-translate-y-1 transition-all">
                        Enter Medical Record Results
                    </a>
                </li>
            </ul>

            <div class="mt-6 text-center">
                <a href="${pageContext.request.contextPath}/logout.jsp" class="bg-red-600 text-white px-4 py-2 rounded-md shadow-md hover:bg-red-700 transition-all">
                    Logout
                </a>
            </div>
        </div>
    </div>

</body>
</html>

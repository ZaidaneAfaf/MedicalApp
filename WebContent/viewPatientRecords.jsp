<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Patient Medical Records</title>
    <!-- Ajout de Tailwind CSS via CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Ajout de particles.js -->
    <script src="https://cdn.jsdelivr.net/npm/particles.js@2.0.0/particles.min.js"></script>
    <style>

        /* Couleur de fond pour la navbar */
        .navbar-bg {
            background: #5271FF;
        }

        /* Couleur pour les noms de colonnes */
        .header-bg {
            background: #5271FF;
        }

        /* Couleur pour les boutons */
        .btn-bg {
            background: #5271FF;
        }
    </style>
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
        <div class="bg-white shadow-md rounded-lg p-8 w-full max-w-4xl animate-fade-in">
            <h2 class="text-2xl font-bold mb-6 text-center btn-bg text-white">Patient Medical Records</h2>

            <table class="min-w-full bg-white border border-gray-300">
                <thead class="header-bg text-white">
                    <tr>
                        <th class="hidden-column py-2 px-4">Record ID</th> <!-- Hidden Record ID header -->
                        <th class="py-2 px-4">Patient Name</th>
                        <th class="py-2 px-4">Treatments</th>
                        <th class="py-2 px-4">Remarks</th>
                        <th class="py-2 px-4">Medical History</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="record" items="${medicalRecords}">
                        <tr class="border-b border-gray-300">
                            <td class="hidden-column py-2 px-4">${record.id}</td> <!-- Hidden Record ID cell -->
                            <td class="py-2 px-4">${record.patientName}</td>
                            <td class="py-2 px-4">${record.traitements}</td>
                            <td class="py-2 px-4">${record.remarques}</td>
                            <td class="py-2 px-4">${record.antecedentsMedicaux}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/doctorHome.jsp" class="btn-bg text-white px-4 py-2 rounded-md shadow hover:bg-blue-700 transition-all">
                    Back to Home
                </a>
            </div>
        </div>
    </div>

</body>
</html>

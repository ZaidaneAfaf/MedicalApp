<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Medical Records</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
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

        /* Couleurs pour les statuts */
        .status-valid {
            background-color: #d4edda;
        }
        .status-invalid {
            background-color: #f8d7da;
        }
        .status-na {
            background-color: #fff3cd;
        }
    </style>
</head>
<body class="min-h-screen flex flex-col bg-gradient-to-r from-[#E3F2FD] via-[#5271FF] to-[#E3F2FD]">

    <!-- Logo en haut à gauche -->
    <div class="absolute top-4 left-4">
        <img src="${pageContext.request.contextPath}/autrec.png" alt="Hospital Logo" class="w-48 h-48 object-contain">
    </div>

    <!-- Conteneur de la page, largeur limitée avec max-w-4xl -->
    <div class="flex-grow flex items-center justify-center p-6">
        <div class="container mx-auto p-6 bg-white rounded-lg shadow-md max-w-4xl w-full animate-fade-in">
            <h2 class="text-3xl font-bold text-gray-800 text-center mb-6">Manage Medical Records</h2>

            <!-- Services Table -->
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead class="header-bg text-white">
                        <tr>
                            <th class="py-3 px-4 font-medium text-sm">Patient Name</th>
                            <th class="py-3 px-4 font-medium text-sm">Service Name</th>
                            <th class="py-3 px-4 font-medium text-sm">Date Requested</th>
                            <th class="py-3 px-4 font-medium text-sm">Status</th>
                            <th class="py-3 px-4 font-medium text-sm text-center">Actions</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        <c:forEach var="request" items="${consultationRequests}">
                            <tr>
                                <td class="py-3 px-4 text-gray-800">${request.patientName}</td>
                                <td class="py-3 px-4 text-gray-800">${request.serviceName}</td>
                                <td class="py-3 px-4 text-gray-800">${request.dateRequest}</td>
                                <td class="py-3 px-4 text-gray-800">
                                    <span class="badge badge-${request.status == 'Pending' ? 'warning' : 'success'}">
                                        ${request.status}
                                    </span>
                                </td>
                                <td class="py-3 px-4 flex justify-center gap-3">
                                    <a href="createMedicalRecord.do?id=${request.id}" class="btn-bg text-white px-3 py-1 rounded-md shadow-sm hover:bg-blue-700 transition">Manage Record</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 transition">Back to Home</a>
            </div>
        </div>
    </div>

</body>
</html>

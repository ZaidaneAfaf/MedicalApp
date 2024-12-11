<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Consultations</title>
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

    <!-- Particles Background -->
    <div id="particles-js"></div>

    <!-- Logo en haut à gauche -->
    <div class="absolute top-4 left-4">
        <img src="${pageContext.request.contextPath}/autrec.png" alt="Hospital Logo" class="w-48 h-48 object-contain">
    </div>

    <!-- Conteneur de la page, largeur limitée avec max-w-4xl -->
    <div class="flex-grow flex items-center justify-center p-6">
        <div class="container mx-auto p-6 bg-white rounded-lg shadow-md max-w-4xl w-full animate-fade-in">
            <h2 class="text-3xl font-bold text-gray-800 text-center mb-6">Manage Consultations</h2>

            <!-- Filter Dropdown -->
            <div class="flex justify-end items-center mb-4">
                <form action="manageConsultations.do" method="get" class="flex items-center gap-2 max-w-sm w-full">
                    <label for="statusFilter" class="text-sm font-medium text-gray-700">Filter by Status:</label>
                    <select name="status" id="statusFilter" class="p-2 bg-gray-50 border rounded-md text-gray-700 shadow-sm focus:ring-teal-500 focus:border-teal-500 w-full" onchange="this.form.submit()">
                        <option value="">All</option>
                        <option value="N/A" ${statusFilter == 'N/A' ? 'selected' : ''}>N/A</option>
                        <option value="Valide" ${statusFilter == 'Valide' ? 'selected' : ''}>Valid</option>
                        <option value="Non Valide" ${statusFilter == 'Non Valide' ? 'selected' : ''}>Non Valide</option>
                    </select>
                </form>
            </div>

            <!-- Consultation Table -->
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead class="header-bg text-white">
                        <tr>
                            <th class="py-3 px-4 font-medium text-sm">Patient Name</th>
                            <th class="py-3 px-4 font-medium text-sm">Service Name</th>
                            <th class="py-3 px-4 font-medium text-sm">Date Requested</th>
                            <th class="py-3 px-4 font-medium text-sm">Rendez-vous</th>
                            <th class="py-3 px-4 font-medium text-sm">Status</th>
                            <th class="py-3 px-4 font-medium text-sm">Mutuelle</th>
                            <th class="py-3 px-4 font-medium text-sm text-center">Action</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        <c:forEach var="request" items="${consultationRequests}">
                            <tr class="${request.status == 'Valide' ? 'status-valid' : request.status == 'Non Valide' ? 'status-invalid' : 'status-na'}">
                                <td class="py-3 px-4 text-gray-800">${request.patientName}</td>
                                <td class="py-3 px-4 text-gray-800">${request.serviceName}</td>
                                <td class="py-3 px-4 text-gray-800">${request.dateRequest}</td>
                                <td class="py-3 px-4 text-gray-800">
                                    <c:choose>
                                        <c:when test="${not empty request.rendezVous}">
                                            ${request.rendezVous}
                                        </c:when>
                                        <c:otherwise>
                                            Not Scheduled
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="py-3 px-4 text-gray-800">${request.status}</td>
                                <td class="py-3 px-4 text-gray-800">${request.mutuelle ? 'Yes' : 'No'}</td>
                                <td class="py-3 px-4 flex justify-center gap-3">
                                    <a href="updateConsultationStatus.do?id=${request.id}&status=Non Valide" class="btn-bg text-white px-3 py-1 rounded-md shadow-sm hover:bg-blue-700 transition text-center">Non Valide</a>
                                    <a href="viewConsultationDetails.do?id=${request.id}" class="btn-bg text-white px-3 py-1 rounded-md shadow-sm hover:bg-blue-700 transition text-center">View Details</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <!-- Back to Home Button -->
            <div class="mt-6 text-center">
                <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 transition text-center">Back to Home</a>
            </div>
        </div>
    </div>

</body>
</html>

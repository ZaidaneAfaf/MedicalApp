<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="common.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Medical Services</title>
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
    <script type="text/javascript">
        function confirmDelete(serviceId) {
            if (confirm("Are you sure you want to delete this service?")) {
                window.location.href = "${pageContext.request.contextPath}/deleteService.do?id=" + serviceId;
            }
        }
    </script>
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
            <h2 class="text-3xl font-bold text-gray-800 text-center mb-6">Manage Medical Services</h2>

            <!-- Actions Buttons -->
            <div class="flex justify-end gap-4 mb-4">
                <a href="${pageContext.request.contextPath}/addServiceForm.do" class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 transition">Add New Service</a>
                <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn-bg text-white px-4 py-2 rounded-md shadow-md hover:bg-blue-700 transition">Back to Home</a>
            </div>

            <!-- Success and Error Messages -->
            <c:if test="${not empty successMessage}">
                <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative mb-4" role="alert">
                    ${successMessage}
                </div>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative mb-4" role="alert">
                    ${errorMessage}
                </div>
            </c:if>

            <!-- Services Table -->
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead class="header-bg text-white">
                        <tr>
                            <th class="py-3 px-4 font-medium text-sm">ID</th>
                            <th class="py-3 px-4 font-medium text-sm">Service Name</th>
                            <th class="py-3 px-4 font-medium text-sm">Price</th>
                            <th class="py-3 px-4 font-medium text-sm text-center">Actions</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        <c:forEach var="service" items="${services}">
                            <tr>
                                <td class="py-3 px-4 text-gray-800">${service.id}</td>
                                <td class="py-3 px-4 text-gray-800">${service.nomService}</td>
                                <td class="py-3 px-4 text-gray-800">${service.price}</td>
                                <td class="py-3 px-4 flex justify-center gap-3">
                                    <a href="${pageContext.request.contextPath}/editServiceForm.do?id=${service.id}" class="btn-bg text-white px-3 py-1 rounded-md shadow-sm hover:bg-blue-700 transition">Edit</a>
                                    <a href="javascript:void(0);" onclick="confirmDelete(${service.id})" class="btn-bg text-white px-3 py-1 rounded-md shadow-sm hover:bg-blue-700 transition">Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</body>
</html>
